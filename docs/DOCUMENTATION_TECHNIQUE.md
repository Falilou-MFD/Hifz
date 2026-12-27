# Documentation technique — Hifz (état 2026-11-13)

Document vivant, à mettre à jour à chaque étape significative. Décrit l’implémentation réelle (et non les intentions) ; les décisions fonctionnelles restent dans `docs/DECISIONS_VALIDEES.md`.

## 1. Pile et environnement
- Flutter 3.50.0 / Dart 3.14.0 (`C:\src\flutter\bin`, non global dans le PATH).
- Cible prioritaire : mobile ; plateformes générées : Android, iOS, Windows, Web.
- Persistance locale : Drift + SQLite via `drift_flutter` (`AppDatabase`, fichier `hifz_db`).
- Corpus : assets versionnés, lecture seule ; audio hors dépôt.
- Dépendances notables : `drift`, `drift_flutter`, `drift_dev`, `build_runner`, `xml`, `path_provider`, `path`.

## 2. Arborescence applicative (`app/lib`)
```
core/
  app_services.dart       # singletons corpus + DB, init corpus
  constants.dart          # 6236/6214, riwāya, wolof 20:46, bitrates
  evaluation_models.dart  # Attempt, AidLevel, SemanticLevel, FluencyEvent
  passage_state.dart      # 5 états + transitions autorisées
  review_schedule.dart    # décision révision/consolidation/apprentissage, B1–B4
data/
  corpus/                 # modèles + chargement/parsing Hafs/Warsh/traductions/wolof
  database/               # tables, base Drift, code généré
features/
  home/                   # tableau de bord
  library/                # sourates Hafs/Warsh
  reading/                # versets + FR/EN/translit/wolof
  session/                # création passage + séance guidée
  evaluation/             # saisie évaluation + effet sur état/échéance
  progress/               # passages et évaluations enregistrés
  reference/              # placeholder banque de références Hafs
```

## 3. Modèle de données (Drift)
- `Passages` : `id`, `riwaya`, `surah`, `ayahStart`, `ayahEnd`, `state`, `dueAt`, `updatedAt`, `reviewStep`.
  - Clé unique : `(riwaya, surah, ayahStart, ayahEnd)`.
  - État par défaut : `nouveau`.
- `Evaluations` : `riwaya`, `surah`, `ayahStart`, `ayahEnd`, `evaluatorType` (`self`/`responsable`), `accuracyScore` (nullable), `fluencyScore` (nullable), `aidLevel` (A0–A5), `sLevel` (S0–S3), `fEvents`, `autoCorrige`, `notes`, `createdAt`.
  - Évaluations auto et responsable séparées ; A5 ⇒ notes nulles.
- `ReferenceRecordings` : métadonnées audio (chemin, SHA-256, consentement, statut). Pas encore exploité par l’UI.

Aucun mélange Hafs/Warsh : toutes les requêtes sont filtrées par `riwaya`.

## 4. Corpus et intégration
- Hafs : `assets/corpus/hafs/tanzil-uthmani.xml` (Tanzil Uthmani v1.1), 114/6236 contrôlés au chargement.
- Warsh : `assets/corpus/warsh/kfgqpc_warsh_v30.json`, 114/6214 contrôlés.
- Traductions : `fr.hamidullah.txt`, `en.pickthall.txt`, `en.transliteration.txt` (format `sourate|ayah|texte`, 6236 entrées chacune).
- Wolof : `wolof/quran_wolof.json` (6235 entrées) ; 20:46 renvoie « traduction indisponible ».
- Sources canoniques `data/` et `wolof/` non modifiées ; provenance/licences/hashes dans `data/README.md` et `docs/INTEGRATION_CORPUS.md`.

## 5. Règles implémentées (`core/`)
### 5.1 États (`passage_state.dart`)
`nouveau`, `en apprentissage`, `à consolider`, `consolidé`, `en révision`.
Transitions autorisées codées dans `PassageTransitions.allowed` (pas de passage direct `nouveau → consolidé`).

### 5.2 Tentatives (`evaluation_models.dart`)
`Attempt` porte aide A0–A5, exactitude/fluidité (null pour A5), niveau S, événement F, S1 corrigée, S2/F2 répétée.
`isMemorizationPass` = A0, ≥ 3/≥ 3, sans S1 ni F1.

### 5.3 Révision (`review_schedule.dart`)
- Échelle : J+1, J+3, J+7, J+14, J+30, J+60, J+120, J+240 (plafond).
- `classifyReview` : pratique (A5), succès net, succès avec réserve, échec (≤ 2, S1 non corrigée, F1, aide A3+).
- `decideReview` : net → étape suivante ; réserve → même étape ; échec → même étape + consolidation recommandée ; pratique → inchangé.
- `stepAfterConsolidation` : reprise deux étapes en arrière, minimum J+1.
- `consolidationSatisfied` : deux tentatives A0 consécutives réussies.
- `learningOutcome` : aucune A0 → apprentissage ; deux A0 consécutives réussies → consolidé proposé ; sinon consolidation proposée.
- `recommendRepetitions` : B1 (réussite rapide), B2 (défaut), B3 (≥ 2 échecs), B4 (échecs consécutifs, erreurs graves, passage long) + segmentation.

## 6. Parcours UI
- **Accueil** : tableau de bord (passages suivis, révisions dues, répartition des états, accès direct à une séance pré-remplie).
- **Bibliothèque** : bascule Hafs/Warsh, liste des 114 sourates, compteur de versets.
- **Lecture** : versets de la sourate, options FR/EN/translit/wolof, arabe aligné à droite.
- **Créer un passage** : type, riwāya, plage, état initial ; enregistrement Drift.
- **Séance guidée** : mode apprentissage/consolidation/révision ; affichage A5 du texte ; saisie des tentatives (A0–A5, S/F, flags) ; résultat calculé en direct ; clôture persistant évaluations + état + étape + échéance.
- **Évaluation** : auto vs responsable, A0–A5, S0–S3, exactitude/fluidité ; met à jour état/échéance via `decideReview`.
- **Suivi** : liste des passages et évaluations enregistrés.
- **Références Hafs** : écran placeholder (étape 4).

## 7. Tests et vérifications
- `app/test/corpus_repository_test.dart` : compteurs/bornes Hafs, Warsh, traductions, wolof 20:46.
- `app/test/review_rules_test.dart` : classification, décisions, consolidation, apprentissage, bandes B1–B4, transitions d’états.
- `app/test/widget_test.dart` : démarrage de l’application avec `passageLoader` injecté (évite Drift/path_provider en test).
- Commandes : `C:\src\flutter\bin\flutter.bat analyze` (0 issue), `flutter test` (27/27), `flutter build web --release` (OK).

## 8. Limites et dette technique
- **Web** : `driftDatabase` exige des options web (`sqlite3.wasm`, `drift_worker.js`) non fournies ; le tableau de bord dégrade proprement, mais les écritures ne sont pas disponibles sur le web. À traiter si le web devient prioritaire.
- **Audio** : lecture/téléchargement non implémentés ; l’écran références est un placeholder.
- **Synchronisation** : non implémentée ; tout est local.
- **Responsable léger** : non implémenté (évaluations `responsable` saisissables localement seulement).
- **Notifications/échéances** : pas de rappels planifiés ; le tableau de bord calcule les dues à l’ouverture.
- **Validation appareil** : build web OK ; essai manuel mobile/Windows encore à faire.
- **UI** : formulaires simples, pas encore d’accessibilité/ergonomie avancée ni de localisation.

## 9. Sécurité et données
- Données locales uniquement ; pas d’envoi tiers.
- Audio hors dépôt ; consentement/traçabilité prévus avant enregistrement (étape 4).
- Aucun secret dans le dépôt.
- Évaluations auto/responsable séparées, sans moyenne combinée.

## 10. Prochaines étapes techniques
1. Essai manuel du parcours sur appareil/émulateur ; corriger les frictions.
2. Étape 4 : enregistrement in-app guidé Hafs + guide calibration + `ReferenceRecordings`.
3. Audio Hafs à la demande (128 kbps défaut, repli 64), hors dépôt.
4. Synchronisation différée et rôles (responsable léger).
5. Compléter la documentation (sécurité, données, prévisions, améliorations, dette).
