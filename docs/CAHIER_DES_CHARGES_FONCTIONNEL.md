# Cahier des charges fonctionnel — Hifz

Version 0.1 — base de travail à valider, pas encore une validation complète du MVP.

## 1. Vision et utilisateurs
Application d'aide à la mémorisation du Coran : apprentissage de nouveaux passages, consolidation des acquis, séances et suivi. Modes individuel et groupe ; groupe de moins de 50 membres au lancement. L'admission à un groupe nécessite l'approbation du responsable. Téléphone prioritaire, synchronisation avec ordinateur.

## 2. Riwāya et corpus
L'utilisateur choisit Hafs ou Warsh. Les ressources et enregistrements doivent rester associés à la bonne riwāya. Les corpus validés à prendre en charge sont : texte arabe Hafs, texte arabe Warsh, translittération, traduction française et traduction anglaise. La source, la version, la licence et les contrôles d'intégrité doivent être documentés. Ne jamais inventer ou corriger de mémoire le texte coranique.

## 3. Fonctions principales
- Lecture et navigation par verset, sourate et plage personnalisée.
- Programme de nouveaux versets et suivi des séances.
- Révision espacée des passages déjà travaillés.
- Répétitions supplémentaires immédiates si la récitation révèle une fragilité.
- Autoévaluation de l'utilisateur et évaluation indépendante du responsable.
- Fonctionnement hors ligne pour lecture, séances et évaluations, puis synchronisation différée.
- Audio privé par défaut ; téléchargement de passages choisis ; segmentation par verset, sourate ou plage personnalisée.
- Plusieurs récitateurs Hafs ; plusieurs récitateurs Warsh après vérification de chaque source.
- Notes manuelles dans le MVP. Reconnaissance vocale et correction automatisée avancées ultérieurement.

## 4. Évaluation validée
Deux dimensions distinctes, chacune notée de 1 à 4 :
- **Exactitude** : fidélité au texte attendu selon la riwāya. Elle prend en compte le nombre et la gravité des erreurs.
- **Fluidité** : continuité, hésitations, interruptions et blocages. Elle ne mesure ni la vitesse ni la beauté de la voix.

Les évaluations utilisateur et responsable sont enregistrées séparément ; aucune ne remplace l'autre. L'unité évaluée peut être un verset, un groupe de versets ou une plage personnalisée. Aucune moyenne combinée ou note globale n'est validée. Le tajwid et la prononciation sont hors de ces deux notes et pourront avoir un module distinct ultérieur.

**Évaluation du responsable (ajout validé le 2026-10-26).** Le MVP B prévoit deux modes : en direct, sans enregistrement ni partage audio dans l'application, et différé, avec un enregistrement de la récitation soumis au responsable lié. Les évaluations utilisateur et responsable restent séparées. Les règles de consentement, d'accès, de conservation, de suppression et d'indépendance des deux évaluations restent à définir.

**Audio différé (ajout validé le 2026-10-26).**
- Enregistrement explicite d'une tentative A0–A4 ; A5 non soumise ; pas d'enregistrement en arrière-plan.
- Partage explicite à un responsable destinataire ; pré-écoute, reprise, suppression avant envoi ; annulation avant validation.
- Accès limité à l'élève et au responsable destinataire ; chiffrement ; pas de lien public, de téléchargement, de copie persistante ni de service tiers.
- Écoute humaine uniquement ; journalisation des accès et suppressions.
- Audio supprimé 30 jours après l'évaluation ; notes et métadonnées conservées ; sauvegardes alignées.
- Évaluations à l'aveugle : chacune est saisie sans voir celle de l'autre.
- Anonymat optionnel dans les deux sens : soumission anonyme (identité révélée après validation) et évaluation anonyme (identité du responsable non affichée, traçabilité interne). Anonymat d'affichage, pas absolu.
- Le défaut d'anonymat et les règles de modification/révélation restent à fixer.
- Cas d'une soumission non évaluée à confirmer.

Une erreur corrigée spontanément peut rester compatible avec une note d'exactitude de 3/4 selon sa gravité, sa fréquence et la longueur du passage. Ne pas appliquer de quota universel d'erreurs.

**Gravité sémantique (ajout validé le 2026-10-26).** La référence d'exactitude reste le texte arabe de la riwāya choisie. La traduction retenue sert de garde-fou (A) ; le jugement humain de l'évaluateur (B) fixe le niveau, B étant prioritaire.
- **S1** : change le référent, la prédication, la négation, ou introduit un sens incompatible avec le texte attendu ; motivation obligatoire.
- **S2** : le sens global reste compatible, mais le texte n'est pas exact.
- **S3** : aucune forme ni sens concurrent n'apparaît.
- **S0** : aucune divergence textuelle ; relève de la fluidité.

En cas de doute entre deux niveaux : S2 avec mention de réserve. S2 et S3 restent des erreurs d'exactitude ; le niveau S ne détermine pas à lui seul la note sur 4.

**Échelle d'exactitude 1–4 (ajout validé le 2026-10-26).**
- **4 — Très fidèle** : aucune S1/S2 ; S3 rares et isolées.
- **3 — Fidèle avec réserves** : S2 isolées, S3 répétées, ou S1 isolée auto-corrigée avec sens final rétabli.
- **2 — Partiellement fidèle** : S1 non corrigée isolée, S2 répétées, ou S3 envahissantes ; le sens global reste identifiable.
- **1 — Non fidèle** : S1 non corrigées répétées, ou S1 majeure rendant le passage méconnaissable.

Plafonds : S1 non corrigée ≤ 2 ; S2 ≤ 3 ; S1 corrigée isolée ≤ 3 ; S1 corrigée répétée ≤ 2 ; S3 seule ≤ 4, avec baisse possible si envahissante. « Isolé / répété / envahissant » est relatif à la longueur du passage. Une S3 rare et isolée est tolérée en 4.

**Échelle de fluidité 1–4 (ajout validé le 2026-10-26).**
- **4 — Fluide** : continuité stable ; au plus une F3 isolée ; aucune F1/F2.
- **3 — Globalement fluide** : quelques F3, ou une F2 isolée ; continuité majoritaire ; aucune F1.
- **2 — Irrégulier** : F3 répétées, F2 répétées, ou une F1 isolée surmontée ; continuité fréquemment rompue.
- **1 — Très interrompu** : F1 répétées, F2 envahissantes, ou continuité non maintenue sans reprises/aides.

F1 = blocage ; F2 = interruption/reprise ; F3 = hésitation brève ; F0 = aucun événement. Plafonds : F1 ≤ 2 ; F1 répétées → 1 ; F2 ≤ 3 ; F2 répétées → 2 ; F3 seule ≤ 4 ; F3 répétées → 3 ; F3 envahissantes → 2. Une F3 isolée est tolérée en 4. « Isolé / répété / envahissant » est relatif à la longueur du passage. La vitesse, la beauté de la voix, le tajwid et la prononciation ne comptent pas.

**Aides du responsable (ajout provisoire validé le 2026-10-26, à confirmer par test).**
Taxonomie : A0 aucune ; A1 indice non textuel ; A2 repère textuel partiel ; A3 fourniture ponctuelle du texte ; A4 reprise guidée ; A5 affichage continu ou lecture.
- Exactitude plafonnée par l'aide la plus intrusive : A0/A1 → 4 ; A2 → 3 ; A3/A4 → 2 ; A5 → non évaluée en mémorisation.
- Fluidité régie par les F-événements ; pas de plafond d'aide A1–A4.
- A5 = lecture assistée, sans notes de mémorisation ; compte comme pratique.
- Plafond effectif d'exactitude = minimum entre plafond d'aide et plafonds S.
- Étiquette d'aide affichée avec les notes ; niveau d'aide utilisé par l'adaptatif.

## 5. Répétitions adaptatives
Le nombre de répétitions supplémentaires doit s'adapter à la gravité et à la fréquence des erreurs, à la longueur du passage et à la réussite des tentatives suivantes. Elles sont distinctes du calendrier de révision espacée.

Après des erreurs mineures corrigées spontanément, afficher une alerte de consolidation, par exemple :

> Tu as corrigé tes erreurs spontanément, mais ce passage mérite encore d’être consolidé. Révise-le ou relis-le plusieurs dizaines de fois si nécessaire, jusqu’à pouvoir le réciter avec davantage de stabilité, avant de passer à un autre passage.

Le nombre de répétitions est adaptatif, pas fixe. Privilégier une récitation attentive de mémoire plutôt qu'une répétition mécanique. L'alerte conseille mais ne bloque pas automatiquement la progression. Le passage peut rester prioritaire dans le programme. L'algorithme exact reste à arbitrer.

**Séance de consolidation (ajout validé le 2026-10-26).**
- Déroulement : entrée avec recommandation adaptative ; préparation écoute/lecture non évaluée ; répétitions de travail ; au moins deux tentatives de validation A0 ; clôture.
- Critère de fin : deux tentatives consécutives A0 avec exactitude ≥ 3 et fluidité ≥ 3, sans S1 (même corrigée) ni F1 ; S2/S3 et F2/F3 isolés tolérés ; une S2 ou une F2 répétée au même endroit constitue une réserve.
- La recommandation de répétitions est une fourchette adaptative non bloquante ; l'arrêt est possible à tout moment.
- Évaluateur de référence : l'utilisateur en individuel, le responsable en supervisé ; les deux évaluations restent séparées.
- Effet : critère atteint → passage `consolidé` et entrée dans la révision espacée ; sinon reste `à consolider` et prioritaire.
- Données conservées : passage, date/durée, nombre de tentatives, aides, notes finales, critère atteint, motif d'arrêt.

**Répétition adaptative — recommandation (ajout validé le 2026-10-26).**
- Tentative = récitation de mémoire de l'unité (A0–A4) ; A5 = préparation non comptée.
- Réussite de validation = A0, exactitude ≥ 3, fluidité ≥ 3, sans S1 ni F1 ; deux réussites consécutives = série validante.
- Bandes indicatives : B1 5–10 ; B2 10–20 ; B3 20–40 ; B4 40+ ou segmentation.
- Facteurs : gravité/densité des S, longueur, niveau d'aide, historique.
- Segmentation proposée si B4, passage long avec erreurs concentrées, ou échec après la borne haute.
- Réussite rapide → bande inférieure ; échec → bande supérieure ou segmentation ; deux échecs consécutifs → segmentation recommandée.
- Pas de quota bloquant ; arrêt possible ; priorité élevée pour B3/B4.

**Révision espacée — calendrier (ajout validé le 2026-10-26).**
- Échelle : J+1, J+3, J+7, J+14, J+30, J+60, J+120, J+240 ; plafond MVP J+240.
- Seules les révisions dues font avancer l'échelle ; une révision anticipée est une pratique ; une révision manquée reste due, sans pénalité.
- Succès net : A0, ≥ 3/≥ 3, aucune S1, aucune F1, pas de S2/F2 répétée au même endroit → étape suivante.
- Succès avec réserve : A0, ≥ 3/≥ 3, mais S1 corrigée isolée, S2/F2 répétée, ou aide A1/A2 → même étape.
- Échec : ≤ 2, S1 non corrigée, F1, ou aide A3+ → `à consolider` + consolidation recommandée.
- Après consolidation réussie : reprise deux étapes en arrière (minimum J+1).
- A5 : pratique, sans mise à jour du calendrier.
- Calcul basé sur l'évaluation du responsable de séance ; l'autre évaluation reste séparée.
- Valeurs et recul à calibrer par test.

**États des passages (ajout validé le 2026-10-26).**
- `nouveau` : aucune séance commencée.
- `en apprentissage` : mémorisation initiale en cours, sur une ou plusieurs séances.
- `à consolider` : mémorisation faite mais critère non atteint, ou échec de révision ; priorité.
- `consolidé` : critère atteint, en attente de la prochaine révision due (J+1 initial ou intervalle de reprise).
- `en révision` : au moins une révision due du cycle espacé effectuée ; calendrier actif.
- Transitions : `nouveau` → `en apprentissage` ; `en apprentissage` → `consolidé` ou `à consolider` ; `à consolider` → `consolidé` ou `en apprentissage` ; `consolidé` → `en révision` ou `à consolider` ; `en révision` → `en révision` ou `à consolider`.
- A5, pratique anticipée et révision manquée ne changent pas l'état.
- Aucun passage manuel direct à `consolidé` sans critère ; les actions manuelles limitées sont journalisées.
- Ignorer une recommandation ne change pas l'état ; l'action est journalisée et la recommandation peut revenir à l'échéance suivante.
- Pour un passage segmenté, chaque sous-unité suit ce modèle ; l'état du parent sera dérivé.

**Séance d'apprentissage initial (ajout validé le 2026-10-26).**
- Objet : passer de `nouveau` à `en apprentissage`, puis préparer la consolidation.
- Phases : cadrage (unité/segment, riwāya, audio, découpage) ; écoute/lecture A5 non évaluée ; apprentissage par segments avec texte puis de mémoire ; liaison du passage croissant ; évaluation de fin ; clôture.
- Les bandes B1–B4 restent réservées à la consolidation.
- Pas de quota fixe ; segments ajustables ; arrêt possible ; progression conservée.
- Évaluation de fin : une ou deux tentatives A0 sur l'unité travaillée ; notes exactitude/fluidité, S/F, aide ; note finale = dernière A0.
- Sortie : aucune A0 → `en apprentissage` ; une A0 ou deux non consécutives/avec réserve → proposer `à consolider` ; deux A0 consécutives ≥ 3/≥ 3 sans S1 ni F1 → proposer `consolidé`.
- A5 non évaluée ; A1–A4 plafonnées ; seules les A0 comptent pour la sortie.
- Évaluations utilisateur/responsable séparées ; l'évaluation du responsable de séance pilote la recommandation.
- Données : unité, segments, tentatives, aides, notes, S/F, décision, durée.

## 6. Hors ligne, synchronisation et sécurité
Lecture, séances et évaluations doivent être possibles hors ligne, avec synchronisation ultérieure. Les règles de conflit entre appareils restent à définir. Définir les rôles, les droits, la conservation et la suppression des données avant implémentation. Les enregistrements audio sont privés par défaut ; aucun envoi à un service tiers sans décision explicite.

## 7. MVP et validation
Le MVP doit couvrir le cœur fonctionnel : textes fiables, choix de riwāya, suivi des passages, séances, évaluations manuelles, révision et mode hors ligne. Le périmètre validé est l'option B : cœur individuel + responsable léger.

**Périmètre MVP (ajout validé le 2026-10-26).**
- Inclus : mode individuel ; Hafs et Warsh ; sélection par verset/sourate/plage ; apprentissage initial, consolidation, révision espacée, cinq états, répétitions adaptatives ; évaluations manuelles exactitude/fluidité avec S/F et aides ; audio limité aux passages vérifiés ; hors ligne avec synchronisation différée ; suivi simple.
- Responsable léger : un responsable peut suivre plusieurs élèves par invitation, avec évaluation indépendante séparée en direct ou différée ; pas de gestion complète de groupe < 50 dans le MVP.
- Différé : groupes < 50 complets, rôles avancés, audio complet, reconnaissance vocale, correction automatique, tajwid, statistiques avancées, notifications complexes.

Avant le code, définir des critères d'acceptation vérifiables pour la fidélité des corpus, les évaluations séparées, les répétitions adaptatives, le fonctionnement hors ligne/synchronisation et les permissions du mode responsable.

## 8. Hors de portée pour le moment
Aucune pile technique, base de données, plateforme d'hébergement, formule mathématique définitive de répétition ou calendrier détaillé n'est encore validé.
