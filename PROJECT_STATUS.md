# PROJECT_STATUS.md — Hifz

Mise en place initiale : 2026-10-26
Dernière mise à jour : 2026-11-13

## État
**Phase :** développement initial autorisé (2026-11-12). **Développement : autorisé explicitement** sur la base des décisions validées.

## Besoins connus
- Modes individuel et groupe ; moins de 50 membres par groupe au lancement.
- Approbation du responsable pour l'admission dans un groupe.
- Téléphone prioritaire et synchronisation ordinateur.
- Lecture, séances et évaluations hors ligne ; synchronisation différée.
- Hafs ou Warsh au choix.
- Révision espacée, nouveau programme de mémorisation et répétitions immédiates adaptatives.
- Autoévaluation et évaluation indépendante du responsable.
- Notes manuelles dans le MVP ; reconnaissance vocale/correction avancée plus tard.
- Corpus validés : arabe Hafs, arabe Warsh, translittération, français, anglais.
- Audio privé par défaut ; passages sélectionnés téléchargeables pour l'écoute hors ligne.
- Préférence pour les solutions gratuites/open source.

## Décisions récentes (2026-10-26)
- Référentiel sémantique de l'exactitude : A (traduction-garde-fou) + B (jugement humain), B prioritaire.
- Grille validée : S1 (sens altéré), S2 (texte inexact, sens compatible), S3 (aucune forme/sens concurrent), S0 (aucune divergence).
- S1 motivé ; doute entre deux niveaux → S2 avec réserve.
- Échelle d'exactitude 1–4 validée, avec plafonds S1/S2 et tolérance d'une S3 rare en 4.
- Échelle de fluidité 1–4 validée, avec événements F1/F2/F3 et plafonds associés.
- Modèle d'aide A0–A5 validé provisoirement : exactitude plafonnée, fluidité par F-événements, A5 lecture assistée ; à confirmer par test.
- Séance de consolidation validée : deux tentatives A0 consécutives ≥ 3/≥ 3, sans S1 ni F1 ; recommandation non bloquante.
- Répétition adaptative validée : bandes B1–B4, fourchettes indicatives, segmentation proposée, garde-fous ; seuils à calibrer par test.
- Révision espacée validée : échelle J+1 à J+240, succès net/réserve/échec, retour `à consolider` et reprise deux étapes en arrière après consolidation ; valeurs à calibrer par test.
- États des passages validés : cinq états, transitions automatiques, actions manuelles limitées, aucun passage manuel direct à `consolidé`.
- Séance d'apprentissage initial validée : phases, évaluation de fin avec une ou deux A0, sortie `à consolider` par défaut ou `consolidé` si critère atteint, sans bandes B1–B4.
- Périmètre MVP validé : option B (cœur individuel + responsable léger) ; groupes < 50 complets, audio complet et fonctions avancées différés.
- Évaluation du responsable validée en option C : en direct sans audio intégré, et différée avec audio partagé ; audio supprimé 30 jours après l'évaluation, notes conservées, évaluations à l'aveugle.
- Anonymat optionnel dans les deux sens : soumission anonyme (identité révélée après validation) et évaluation anonyme (identité du responsable non affichée, traçabilité interne) ; défaut à fixer.
- Les évaluations utilisateur et responsable restent séparées.

## Décisions récentes (2026-11-12)
- Développement explicitement autorisé. Enregistrement in-app guidé des 5–8 premiers cas Hafs (banque de références progressive). Guide de calibration in-app ; tests/résultats reportés. Décompte figé : Hafs 6236, Warsh 6214 (médinois/Mushaf marocain). Schéma de données validé et figé.

## Audit et évolution (2026-11-13)
- **Audit complet réalisé** : `docs/AUDIT_2026-11-13.md`. Build/qualité vérifiés : `flutter analyze` propre, **29/29 tests** après correctifs A3a/A3b, build web release OK.
- **Constats** : mélange Hafs/Warsh (P0) — **corrigé 2026-11-13** ; balises de translittération (outil + échantillon prêts) ; machine à états contournable et A5 avec effet de bord — **corrigés** ; plafonds S/F complets (P1, A3c) ; tableau de bord figé — **corrigé** ; audio/PDF/modes de lecture absents.
- **PROPOSITIONS (non validées)** : plan en 10 phases - audit → translittération/catalogue → correctifs riwaya/états → audio → évaluation → modes de lecture → PDF → design system/refonte → tests/builds → documentation.
- **VALIDÉ 2026-11-13** : Warsh = contenus non arabes désactivés avec message ; translittération = Tanzil nettoyée (échantillon à valider avant les 6236 versets) ; audio = sous-ensemble de validation (3 sourates × 4 récitateurs Hafs + FR/EN). Voir `docs/DECISIONS_VALIDEES.md`.
- **À ARBITRER (non bloquant)** : Mushaf fidèle ; format PDF (A4 recommandé d'abord) ; direction UI/UX / design system.

## Fichiers de départ
- `README.md`, `AGENTS.md`, `PROJECT_STATUS.md`, `PROMPT_INITIAL_OPENCODE.md`
- `docs/CAHIER_DES_CHARGES_FONCTIONNEL.md`
- `docs/DECISIONS_VALIDEES.md`
- `docs/POINTS_A_ARBITRER.md`
- `docs/CORPUS_ET_AUDIO.md`
- `docs/PLAN_DE_DEVELOPPEMENT.md`

## Points ouverts majeurs
- **Tests/calibration (REPORTÉS, décision 2026-11-12)** : exécution des tests/résultats de calibration reportée à une phase ultérieure. Guide de calibration à intégrer **in-app** ; banque de références constituée progressivement via **enregistrement in-app guidé** des 5–8 premiers cas Hafs (puis au-delà), avec consentements/traces et stockage conforme (docs/PROTOCOLE_CONSTITUTION_BANQUE_REFERENCES.md, docs/GUIDE_CALIBRATION_EVALUATEURS.md).
- **Guide/calibration évaluateurs (VALIDÉ 2026-11-02)** : `docs/GUIDE_CALIBRATION_EVALUATEURS.md` — 20–30 cas/riwāya ; seuils 80 %/kappa 0.70/S1 100 % ; recalibration au volume (1/20) ; arbitre 3e évaluateur ; banque Warsh non au MVP.
- **Constitution des banques (actualisé 2026-11-12)** : `docs/PROTOCOLE_CONSTITUTION_BANQUE_REFERENCES.md` — banque de références constituée progressivement via **enregistrement in-app guidé** des 5–8 premiers cas Hafs (puis au-delà), avec consentements/traces et stockage conforme. Hafs seulement (Warsh différé).
- **Corpus/audio (RÉSOLU 2026-11-02)** : Hafs texte = Tanzil Uthmani v1.1 (CC BY 3.0) ; Hafs audio = Islamic Network CDN (1 à 3 récitateurs) ; Warsh texte = KFGQPC inclus, **audio Warsh différé** ; traductions Hamidullah (FR) + Pickthall (EN) + **wolof (`wolof/quran_wolof.json`, droits confirmés)** ; translittération = Tanzil. Voir `docs/CORPUS_INVENTAIRE.md`.
- **Intégration corpus (2026-11-02, Warsh 2026-11-11, traductions 2026-11-12)** : Hafs Tanzil v1.1 **FAIT** (114/6236) ; Warsh KFGQPC v30 **FAIT** (114/**6214**, JSON seul, numérotation propre) ; Wolof **FAIT** (6235, 20:46 manque) ; FR/EN + translittération **FAIT** (`data/translations/`, 6249 lignes chacun, hash/logs) ; audio Hafs **vérifié aux bornes** (1 et 6236, 128/64). Voir `docs/INTEGRATION_CORPUS.md`.
- **Décisions intégration (2026-11-12, VALIDÉES)** : wolof 20:46 → « traduction indisponible » ; Warsh **6214 retenu/figé** (décompte médinois, Mushaf marocain) ; audio Hafs **128 kbps défaut, repli 64** ; **texte/JSON versionnés, audio exclu** du dépôt.

- **Décompte versets (FIGÉ 2026-11-12)** : Hafs **6236**, Warsh **6214** (décompte médinois, Mushaf marocain).
- **Schéma de données (VALIDÉ/FIGÉ 2026-11-12)** : base de conception figée ; ajustements uniquement si problème concret démontré.
- **Précisions mineures restantes** : départ/suppression de compte, exports supplémentaires éventuels, détails techniques téléchargeables si bloquants (sinon reportés à conception).
- **Plafonds S/F (À VÉRIFIER, 2026-11-13)** : les plafonds d'aide et S/F de base sont décidés, mais le calcul complet « isolé / répété / envahissant » exige des flags absents de `Attempt` (`repeatedS1`, `repeatedF1`, `repeatedF3`, S3/F3 envahissante) et des colonnes Drift ; à traiter en A3c avec migration et tests.

## Dette technique connue
- **Web (2026-11-13)** : Drift web nécessite `web/sqlite3.wasm` + `web/drift_worker.js` ; sans eux, le tableau de bord dégrade (message « Suivi indisponible ») et les écritures web échouent. Non bloquant (mobile prioritaire) ; à traiter si le web devient cible.
- Audio, synchronisation, mode responsable léger et notifications restent non implémentés (voir `docs/DOCUMENTATION_TECHNIQUE.md`).

## Erreurs/blocages
- **2026-11-12 (résolu)** : Flutter/Dart absents du PATH en début de session ; SDK disponible à `C:\src\flutter\bin` (Flutter 3.50.0, Dart 3.14.0). Utilisation du chemin complet pour les commandes. PATH utilisateur à ajuster si souhaité.

## Validation prévue
- Tester le modèle d'aide A0–A5 sur des récitations réelles et avec plusieurs évaluateurs avant de le considérer comme définitif.
- Vérifier la lisibilité du couple exactitude/fluidité avec l'étiquette d'aide.
- Confirmer ou réviser les plafonds d'aide après test.
- Tester le calendrier de révision espacée sur des passages consolidés et vérifier que les issues net/réserve/échec produisent des échéances cohérentes.
- Vérifier la lisibilité des cinq états et la cohérence des transitions avec les parcours réels.
- Tester la séance d'apprentissage initial sur des passages de longueurs différentes et vérifier la règle de note finale.

## Derniers fichiers modifiés
- 2026-11-13 : (A2b) — `tool/build_surah_catalog.dart`, `app/assets/catalog/surahs.json`, `data/catalog/{alquran_surah.json,quran_com_chapters_fr.json,README.md}`, `app/lib/data/catalog/surah_catalog.dart`, `app/lib/data/corpus/corpus_repository.dart`, `app/lib/features/library/library_screen.dart`, `app/test/surah_catalog_test.dart`, `app/pubspec.yaml`, `PROJECT_STATUS.md`.
- 2026-11-13 : (A3b) — `app/lib/features/session/session_screen.dart`, `session_flow_screen.dart`, `app/lib/features/home/home_screen.dart`, `PROJECT_STATUS.md`.
- 2026-11-13 : (A3a/A2) — `app/lib/core/constants.dart`, `app/lib/features/reading/reading_screen.dart`, `app/test/reading_warsh_test.dart`, `tool/convert_transliteration.dart`, `docs/TRANSLITTERATION_TANZIL.md`, `docs/echantillons/transliteration_tanzil_echantillon.md`, `docs/DECISIONS_VALIDEES.md`, `PROJECT_STATUS.md`.
- 2026-11-13 : audit/évolution (A1) — `docs/AUDIT_2026-11-13.md` (créé), `PROJECT_STATUS.md` (audit, todo 10 phases, journal, prochaine étape).
- 2026-11-13 : parcours MVP (3, en cours) — `app/lib/core/{app_services,evaluation_models,passage_state,review_schedule}.dart`, `app/lib/features/{home/home_screen,library/library_screen,reading/reading_screen,session/session_screen,session/session_flow_screen,evaluation/evaluation_screen,progress/progress_screen,reference/reference_recording_screen}.dart`, `app/lib/data/database/{tables.dart,app_database.dart,app_database.g.dart}`, `app/test/{widget_test,review_rules_test}.dart`, `docs/DOCUMENTATION_TECHNIQUE.md`, `PROJECT_STATUS.md`.
- 2026-11-12 : corpus assets+chargement (2) — `app/assets/corpus/{hafs/tanzil-uthmani.xml,warsh/kfgqpc_warsh_v30.json,translations/*.txt,wolof/quran_wolof.json}` (copies), `app/lib/data/corpus/{corpus_models.dart,corpus_repository.dart}`, `app/test/corpus_repository_test.dart`, `app/pubspec.yaml` (xml), `PROJECT_STATUS.md`.
- 2026-11-12 : init projet (1) — `app/` (Flutter), `app/pubspec.yaml`, `app/lib/{main.dart,app.dart,core/constants.dart}`, `app/lib/data/database/{tables.dart,app_database.dart,app_database.g.dart}`, `app/lib/features/home/home_screen.dart`, `app/test/widget_test.dart`, arborescence `app/lib/{core,data,features,...}` et `app/assets/corpus/*`, `PROJECT_STATUS.md`.
- 2026-11-12 : autorisation développement + enregistrement/calibration in-app, décompte 6236/6214 figé, schéma figé, tests reportés — `docs/DECISIONS_VALIDEES.md`, `PROJECT_STATUS.md`, `docs/POINTS_A_ARBITRER.md`, `docs/INTEGRATION_CORPUS.md`, `data/README.md`.
- 2026-11-12 : `data/translations/fr.hamidullah.txt`, `data/translations/en.pickthall.txt`, `data/translations/en.transliteration.txt`, `data/translations/meta/*` (Tanzil) ; `data/README.md`, `docs/INTEGRATION_CORPUS.md`, `docs/POINTS_A_ARBITRER.md`, `docs/DECISIONS_VALIDEES.md`, `PROJECT_STATUS.md` (intégration FR/EN/translit + décisions 20:46, Warsh référence provisoire, bitrate 128/64, versionnage texte/JSON).
- 2026-10-26 : `docs/DECISIONS_VALIDEES.md`, `docs/CAHIER_DES_CHARGES_FONCTIONNEL.md`, `docs/POINTS_A_ARBITRER.md`, `PROJECT_STATUS.md` (grille S, échelles, aides, consolidation, répétition adaptative, révision espacée, états, apprentissage, MVP, responsable, audio).
- 2026-10-29 : `docs/DECISIONS_VALIDEES.md` (anonymat défaut, pas de modification après envoi, relance responsable, écrans et parcours MVP, pile technique allégée, rôles et permissions), `docs/POINTS_A_ARBITRER.md` (items anonymat, écrans, pile technique et rôles résolus), `PROJECT_STATUS.md` (prochaine étape, fichiers modifiés).
- 2026-11-02 : `docs/DECISIONS_VALIDEES.md` (ajout section "Évaluations - Riwāya" : facultatif, priorité à l'indiquée, >= 2 tentatives si non indiquée, hors grille S, impact consolidation/révision espacée avec rapprochement, rappel explicite, traçabilité + compléments MVP "Mode responsable léger et audio différé" + règle doute note finale), `docs/CORPUS_INVENTAIRE.md` (création + investigation des sources texte/audio, licences, risques Warsh), `docs/TECH_OFFLINE_SYNC.md` (création selon arbitrages Priorité 4), `docs/QUESTIONNAIRE_A_ARBITRER.md` (53 réponses), `PROJECT_STATUS.md` (mise à jour).
- 2026-11-02 : `docs/CORPUS_INVENTAIRE.md` — investigation : Tanzil Uthmani v1.1 (CC BY 3.0) pour Hafs ; KFGQPC pour Warsh (licence à vérifier) ; Islamic Network CDN pour audio Hafs ; Hamidullah/Pickthall traductions ; translittération à vérifier.
- 2026-11-02 : `docs/CORPUS_INVENTAIRE.md` — décisions finales (Hafs/audio/translittération/Warsh texte validés, audio Warsh différé) + analyse de `wolof/quran_wolof.json` (UTF-8, 114 sourates, 6235 versets, droits confirmés) ; `docs/DECISIONS_VALIDEES.md` (ajout des sources corpus/audio retenues + **réparation du double-encodage** cp1252→UTF-8, accents/em-dashes restaurés) ; `PROJECT_STATUS.md`.
- 2026-11-02 : `docs/GUIDE_CALIBRATION_EVALUATEURS.md` (création + **validation** : 20–30 cas/riwāya, seuils 80 %/kappa 0.70/S1 100 %, recalibration 1/20, arbitre 3e évaluateur, banque Warsh non au MVP) ; `docs/DECISIONS_VALIDEES.md` (entrée de validation) ; `docs/PROTOCOLE_TEST_EVALUATION.md` (lien) ; `docs/POINTS_A_ARBITRER.md` (guide + corpus/audio clôturés) ; `PROJECT_STATUS.md`.
- 2026-11-02 : `docs/PROTOCOLE_CONSTITUTION_BANQUE_REFERENCES.md` (création + **validation des 7 modalités** : WAV 16/44,1 kHz, 60 s/cas, consentement écrit/tracé, mineurs, audio hors dépôt chiffré + SHA-256, conservation/revue annuelle) ; `docs/DECISIONS_VALIDEES.md` (entrée) ; `docs/GUIDE_CALIBRATION_EVALUATEURS.md` (lien) ; `docs/POINTS_A_ARBITRER.md` ; `PROJECT_STATUS.md`.
- 2026-11-02 : `docs/templates/FICHE_CONSENTEMENT.md`, `docs/templates/FICHE_CAS_REFERENCE.md`, `reference/README.md`, `reference/hafs/MANIFEST.csv` (fiches prêtes à remplir) ; `data/hafs/tanzil-uthmani.xml` (Tanzil v1.1 téléchargé, 114/6236, SHA-256) ; `data/README.md` (provenance/intégrité) ; `docs/INTEGRATION_CORPUS.md` (rapport : Hafs/Wolof vérifiés, audio bornes OK, Warsh bloqué) ; `docs/CORPUS_INVENTAIRE.md` ; `docs/POINTS_A_ARBITRER.md` ; `PROJECT_STATUS.md`.
- 2026-11-11 : `data/warsh/kfgqpc_warsh_v30.json` (sept fichiers fournis ; **JSON seul conservé** après vérification de complétude ; 6 exports supprimés, hash archivés) ; `data/README.md` (section Warsh + traçabilité) ; `docs/INTEGRATION_CORPUS.md` (Warsh **FAIT** : 6214 versets, JSON=CSV=TXT=XML=HTML, clé `(riwaya, sourate, ayah)`) ; `docs/CORPUS_INVENTAIRE.md` (Warsh intégré) ; `docs/POINTS_A_ARBITRER.md` ; `PROJECT_STATUS.md`.

## Session en cours (2026-11-12 → 2026-11-13)
**Objectif** : Démarrage du développement (autorisé explicitement). Schéma de données validé/figé. Décompte Hafs 6236 / Warsh 6214 (médinois/Mushaf marocain) figé.

### Todo
- [completed] (1) Initialiser projet Flutter + SQLite/Drift, structure modulaire
- [completed] (2) Intégrer corpus versionné dans assets (`data/`, `wolof/`) avec clés `(riwaya,sourate,ayah)`
- [in_progress] (3) Parcours MVP (accueil, bibliothèque/lecture, apprentissage/consolidation/révision, évaluations/états) — reste correctifs issus de l'audit
- [pending] (4) Enregistrement in-app guidé 5–8 cas Hafs + guide calibration in-app (tests/résultats reportés)
- [pending] (5) Audio Hafs à la demande (128 kbps défaut, repli 64), hors dépôt ; offline/sync/export selon specs
- [completed] (A1) Audit complet + documentation de l'état réel
- [in_progress] (A2a) Translittération Unicode : outil + échantillon prêts (`tool/convert_transliteration.dart`, `docs/TRANSLITTERATION_TANZIL.md`, `docs/echantillons/`), asset complet après validation
- [completed] (A2b) Catalogue 114 sourates : `app/assets/catalog/surahs.json` (arabe, translit, FR/EN, wolof, Hafs 6236/Warsh 6214, type), chargé par `SurahCatalog`, affiché dans la bibliothèque, test de complétude
- [completed] (A3a) P0 riwāya : FR/EN/translittération/wolof désactivés en Warsh + message + test (`reading_warsh_test.dart`)
- [completed] (A3b) P1 : `PassageTransitions` appliquée (pas de saut direct vers consolidé/révision), A5 sans effet sur l'état/calendrier, tableau de bord rafraîchi
- [pending] (A3c) P1 : plafonds S/F explicites + persistance de `repeatedS2`/`repeatedF2` (migration Drift)
- [pending] (A4) Audio : manifeste, téléchargement reprenable + SHA-256, stockage hors dépôt, lecteur hors ligne
- [pending] (A5) Évaluation : libellés/infobulles, flags complets, historique
- [pending] (A6) Trois modes de lecture (classique, Mushaf fidèle si ressources vérifiées, paginé dynamique)
- [pending] (A7) PDF (A4 puis proche Mushaf), export
- [pending] (A8) Design system + refonte UI/UX + espace `design/` + agent design
- [pending] (A9) Tests/acceptation + builds Windows/Android vérifiés
- [pending] (A10) Documentation finale + compte rendu
- [pending] Mise à jour continue de `PROJECT_STATUS.md` à chaque étape significative

### Journal
- 2026-11-12 : Développement autorisé. Init (1) bloquée (Flutter absent) puis débloquée : Flutter 3.50.0 / Dart 3.14.0 à `C:\src\flutter\bin`.
- 2026-11-12 : (1) **terminée** — projet `app/` créé (Flutter, Android/iOS/Windows/Web), structure `lib/core,data,features`, deps `drift`/`drift_flutter ^0.3.1`/`drift_dev`/`build_runner`, DB locale initiale (`Passages`, `Evaluations`, `ReferenceRecordings`, clés `(riwaya,surah,ayah)`), shell app + test widget. `dart run build_runner build`, `flutter analyze` et `flutter test` OK.
- 2026-11-12 : (2) **terminée** — corpus copié en assets (sources `data/`/`wolof/` non modifiées) : Hafs Tanzil XML, Warsh KFGQPC JSON, FR/EN/translit, wolof. `app/lib/data/corpus/{corpus_models.dart,corpus_repository.dart}` (parsing/chargement, clé `(riwaya,surah,ayah)`, Hafs 6236/Warsh 6214 validés, wolof 20:46 → « traduction indisponible »). Dép `xml`. `flutter analyze` + `flutter test` OK (4 tests).
- 2026-11-13 : (3) **en cours** — shell MVP : accueil/tableau de bord (`home_screen`), bibliothèque Hafs/Warsh (`library_screen`), lecture par sourate avec FR/EN/translit/wolof optionnels (`reading_screen`), séance (sélection type/riwāya/plage/état, `session_screen`), évaluation (`evaluation_screen`, A0–A5/S0–S3, auto vs responsable), suivi (`progress_screen`). Persistance Drift : `Passages` passe à `ayahStart/ayahEnd` (clé `(riwaya,surah,ayahStart,ayahEnd)`, état par défaut `nouveau`), helpers `allPassages`/`upsertPassage`/`addEvaluation`/`findPassage`/`evaluationsFor`. Règles testées : `core/{evaluation_models,passage_state,review_schedule}.dart` (états et transitions, succès net/réserve/échec, échelle J+1→J+240, reprise 2 étapes, consolidation 2×A0, sorties apprentissage, bandes B1–B4) — `test/review_rules_test.dart`. Évaluation enregistrée → décision de révision + mise à jour état/échéance. Parcours guidé ajouté (`session_flow_screen`) : mode apprentissage/consolidation/révision, affichage A5 du passage, saisie des tentatives A0–A5 + S/F + flags (S1 corrigée, S2/F2 répétée), résultat calculé en direct (`learningOutcome`, `consolidationSatisfied`, `decideReview`, bandes B1–B4), clôture persistant évaluations + état/étape/échéance. Tableau de bord alimenté par la DB (`home_screen` : passages suivis, révisions dues, répartition des états, accès direct à la séance guidée pré-remplie). Injection `passageLoader` pour les tests widget (évite Drift/path_provider hors appareil). **Vérifié** : `flutter analyze` No issues ; `flutter test` **27/27**. Reste (3) : essai manuel sur appareil/émulateur et affinage UX.

- 2026-11-13 : (A1) **terminée** — audit complet consigné dans `docs/AUDIT_2026-11-13.md` : architecture réelle, conformité aux décisions (P0 mélange Hafs/Warsh, P1 états/A5/plafonds, P2 tableau de bord figé/audio/PDF/modes, P3 tests), sources audio (4 récitateurs Hafs + FR/EN, aucun wolof), sémantique des balises de translittération (`<b>` à supprimer, `<u>` à convertir, table à vérifier), catalogue (AlQuranCloud/Quran.com/wolof), plan en 10 phases et 6 arbitrages. Aucune décision validée modifiée ; propositions en attente.

- 2026-11-13 : (A3a + A2 partiel) — P0 riwāya corrigé : FR/EN/translittération/wolof masqués en Warsh avec message explicite, aucun chargement de ces contenus pour Warsh (`AppConstants.supportsNonArabicContent`, `reading_screen.dart`), test widget (`reading_warsh_test.dart`). Translittération : outil `tool/convert_transliteration.dart` (6236 lignes, 0 balise, 11 commentaires), règles (`docs/TRANSLITTERATION_TANZIL.md`) et échantillon (`docs/echantillons/transliteration_tanzil_echantillon.md`) — génération complète après validation. **Vérifié** : `flutter analyze` propre ; `flutter test` **29/29**.

- 2026-11-13 : (A3b) — machine à états branchée : création en `nouveau` uniquement, séance guidée valide `PassageTransitions` (première séance `nouveau → en apprentissage`, pas de saut direct), A5 seul n'écrit ni état ni échéance (évaluations de pratique conservées), tableau de bord rechargé au retour. **Vérifié** : `flutter analyze` propre ; `flutter test` **29/29**.

- 2026-11-13 : (A2b) — catalogue 114 sourates généré (`app/assets/catalog/surahs.json` : arabe Tanzil, translit/EN AlQuranCloud, FR Quran.com, wolof local, compteurs Hafs 6236/Warsh 6214, type de révélation), snapshots + SHA-256 (`data/catalog/`), outil `tool/build_surah_catalog.dart`, chargement `SurahCatalog` et affichage dans la bibliothèque. **Vérifié** : `flutter analyze` propre ; `flutter test` **30/30**.

- 2026-12-27 : mise sous Git du projet (dépôt initialisé à la racine, branche `main`) et premier envoi vers `https://github.com/Falilou-MFD/Hifz.git` (163 fichiers : docs, corpus texte/JSON, app Flutter, outils). Artefacts de build ignorés (`.dart_tool`, `build`, `ephemeral`, etc.) ; aucun audio. Aucun changement de code applicatif.

## Prochaine étape
1. Valider l'échantillon de translittération (`docs/echantillons/transliteration_tanzil_echantillon.md`) et les points « À vérifier » ; puis lancer `dart run tool/convert_transliteration.dart --all` et brancher l'asset.
2. (A3c) plafonds S/F explicites + migration Drift pour `repeatedS2`/`repeatedF2` (flags `repeatedS1`/`repeatedF1`/`repeatedF3` à ajouter pour « répété »).
3. Enchaîner (A4) audio (sous-ensemble de validation : 3 sourates × 4 récitateurs Hafs + FR/EN, manifeste + SHA-256 + script reprenable). Mettre à jour `PROJECT_STATUS.md` à chaque phase.
