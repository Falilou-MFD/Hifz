# Points à arbitrer

Ces points sont ouverts. OpenCode ne doit pas les décider seul.

## Priorité 1 — Évaluation et mémorisation
1. **Résolu (2026-11-02)** : Cas limites exactitude — S1 majeure = auditeur ne reconnaît plus le passage avec contexte ; S3 envahissante ≥25% des mots/segments (peut descendre à 2 si très envahissante) ; doute sur note finale → note inférieure ; erreurs auto-corrigées comptées uniquement en S avec flag `auto_corrige`.
2. **Résolu (2026-11-02)** : Fluidité — frontière F2/F3 précisée ; blocage avec aide reste F1 ; A0-A4 notés, A5 non évalué en mémorisation.
3. **Reporté (2026-11-12)** : tests/confirmation A0–A5 reportés à une phase ultérieure ; guide de calibration intégré in-app. Règle stricte minimum(plafond_aide, plafond_S) conservée comme base.
4. **Résolu (2026-11-02)** : Consolidation — reprise après interruption avec +1-2 tentatives A0 avant réévaluation ; échec répété → segmentation recommandée sans forcer ; critère identique en supervisé.
5. **Partiellement résolu (2026-11-02)** : Segmentation B4/erreurs concentrées/échec après borne haute, refus avec avertissement, parent consolidé si tous segments consolidés. **À calibrer (reporté 2026-11-12)** : seuils exacts des bandes B1-B4 et unité de suivi (tests reportés).
6. **Partiellement résolu (2026-11-02)** : Révision anticipée sans effet, réserve même étape, reprise -2 (min J+1), priorité `à consolider` avant `en révision`. **À calibrer (reporté 2026-11-12)** : valeurs de l'échelle et recul (tests reportés).
7. **Résolu (2026-11-02)** : Recommandations ignorées journalisées, re-proposition à échéance suivante/prochain jour, compteur dans l'historique.

## Priorité 1 bis — Précisions issues de la grille S (ajout 2026-10-26)
- **Résolu (2026-11-02)** : Garde-fou A en FR+EN selon préférence, précaution avec Warsh, B prioritaire. Désaccord A/B motivé uniquement si impact S (S1/S2).
- **Résolu (2026-11-02)** : Erreurs auto-corrigées comptées uniquement en S + flag `auto_corrige`, pas en fluidité (éviter double comptage).
- **Résolu (2026-11-02)** : Doute sur note finale exactitude/fluidité → note inférieure.
- **Résolu (2026-11-02)** : Mode évalué — A0-A4 notés en mémoire, A5 pratique non évaluée en mémorisation.
- **Résolu (2026-11-02)** : Guide de calibration `docs/GUIDE_CALIBRATION_EVALUATEURS.md` validé — banques 20–30 cas/riwāya ; seuils 80 % / kappa 0.70 / S1 100 % ; recalibration au volume (1/20) ; arbitre 3e évaluateur ; banque Warsh non au MVP.
- **Résolu (2026-11-02)** : `docs/PROTOCOLE_CONSTITUTION_BANQUE_REFERENCES.md` validé (Hafs, Warsh différé) — WAV 16/44,1 kHz ; 60 s/cas ; consentement écrit tracé + accord représentant légal (mineurs) ; audio hors dépôt chiffré + SHA-256 ; conservation = usage + revue annuelle ; stockage chiffré. **Reste à produire** : les enregistrements réels, puis la calibration.
- **Reporté (2026-11-12)** : test A0-A5 et calibration reportés ; guide et collecte enregistrements prévus in-app.
- **Résolu (2026-11-02)** : Taille segments apprentissage initial adaptative (ajustable) ; note finale = dernière A0 (strict).
- **Résolu (2026-10-29)** : Audio différé (défaut nominatif modifiable ; pas de modification après envoi ; relance quotidienne in-app).

## Priorité 2 — MVP
8. **Résolu (2026-10-29)** : Écrans et parcours obligatoires (10 écrans, flux principal, règles UX).
9. **Résolu (2026-11-02)** : Mode responsable léger (invitation, 1 élève/1 responsable, visibilité, évaluation direct/différée, retrait, conservation des évaluations).
10. **Résolu (2026-11-02)** : Passages audio minimaux du MVP — minimum 1, maximum 3 récitateurs Hafs (murattal), source Islamic Network CDN ; pas d'audio Warsh. Détails dans `docs/CORPUS_INVENTAIRE.md`. Reste : contrôles d'intégration (échantillons >=10 versets) à l'implémentation.
11. **Résolu (2026-11-02)** : Traductions/translittérations non affichées par défaut, optionnelles et téléchargeables.
12. **Résolu (2026-11-02)** : Statistiques initiales minimalistes (passages dus + états uniquement).

## Priorité 3 — Groupe et confidentialité
13. **Résolu (2026-10-29)** : Rôles et permissions (2 rôles élève/responsable, permissions par rôle, multi-support, lien invitation, 10 users max).
14. **Partiellement résolu (2026-11-02)** : Retrait défini (par élève ou responsable, conservation des évaluations). **Transfert** non prévu au MVP. **Départ d'un membre** / suppression de compte à préciser si nécessaire.
15. **Résolu (2026-11-02)** : Visibilité responsable limitée à ses élèves liés (états, échéances, soumissions en attente, évaluations qu'il a réalisées). Pas d'accès aux paramètres privés, pas aux autres responsables.
16. **Partiellement résolu** : Notifications badge in-app + locale uniquement (pas de push serveur). Partage audio limité au destinataire unique, pas de partage simultané. Exports via sauvegarde chiffrée JSON. **À préciser** : formats d'export supplémentaires éventuels et règles de consentement détaillées si besoin.

## Priorité 4 — Hors ligne et technique
17. **Résolu (2026-11-02)** : Ressources téléchargeables — audio à la demande (passages sélectionnés), traductions FR/EN et translittération téléchargeables (par langue ou par passage). Texte arabe embarqué.
18. **Résolu (2026-11-02)** : Conflits entre appareils — last-write-wins avec horodatage UTC ; trace discrète possible dans historique/sync.
19. **Résolu (2026-11-02)** : Sauvegarde/récupération — export JSON chiffré (mot de passe obligatoire), restauration complète uniquement au MVP, fichier portable, métadonnées export.
20. **Résolu (2026-10-29)** : Pile technique, auth optionnelle, pas de serveur au démarrage, 10 users max, notifications locales.
21. **Résolu (2026-11-02)** : Téléchargements incomplets — demander confirmation pour reprise, supprimer fichiers partiels après échec définitif. Espace occupé affiché (total + par type), avertissement avant téléchargement.

## Priorité 5 — Corpus et audio
22. **Résolu (2026-11-02)** : Corpus décidés — Hafs texte Tanzil Uthmani v1.1 (CC BY 3.0) ; Warsh texte KFGQPC (texte écrit validé, audio différé) ; translittération Tanzil ; traductions Hamidullah (FR) + Pickthall (EN, domaine public) + wolof (`wolof/quran_wolof.json`, droits confirmés). Détails/versions/licences dans `docs/CORPUS_INVENTAIRE.md`. Reste : contrôles d'intégration (extraction Warsh, alignement `(sourate, ayah)`, rendu 20:46).
23. **Résolu (2026-11-02)** : Audio Hafs — source Islamic Network CDN, 1 à 3 récitateurs murattal (Husary, Alafasy, Al-Muaiqly proposés), bitrate 128/64. EveryAyah écarté en principal (licence inconnue). Pas d'audio Warsh. Reste : contrôle d'indexation + échantillon >=10 versets.
24. **Résolu (2026-11-02)** : Téléchargements incomplets — confirmation reprise, suppression partiels après échec. Espace stockage — avertissement avant téléchargement, affichage espace occupé (total + par type), suppression manuelle.
25. **Intégration corpus (2026-11-02, Warsh 2026-11-11, traductions 2026-11-12)** : Hafs Tanzil v1.1 FAIT (114/6236) ; **Warsh KFGQPC v30 FAIT** (114/**6214**, JSON canonique, numérotation propre) ; Wolof FAIT (6235, 20:46 manquant) ; FR/EN + translittération Tanzil **FAIT** (`data/translations/`, 6249 lignes chacun, hash/logs). Audio CDN vérifié aux bornes. Détails : `docs/INTEGRATION_CORPUS.md`. **Décisions 2026-11-12** : wolof 20:46 → « traduction indisponible » ; Warsh 6214 = **retenu/figé** (décompte médinois, Mushaf marocain ; 2026-11-12) ; audio **128 kbps défaut, repli 64** ; **texte/JSON versionnés, audio exclu**.

## Ordre recommandé
Commencer par les critères de notation, la répétition adaptative, la révision espacée, les états des passages et la séance d'apprentissage initial ; puis le mode responsable léger et le cycle de vie de l'audio différé, les parcours, les rôles, l'offline et l'architecture. Poser une seule question à la fois.
