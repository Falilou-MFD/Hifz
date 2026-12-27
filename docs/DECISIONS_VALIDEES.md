# Décisions validées — Hifz

Seules les décisions explicitement acceptées par l'utilisateur figurent ici.

## Produit
- Modes individuel et groupe.
- Moins de 50 membres par groupe au lancement.
- Admission d'un membre soumise à l'approbation du responsable.
- Téléphone prioritaire, synchronisation ordinateur.
- Lecture, séances et évaluations utilisables hors ligne, avec synchronisation différée.
- Préférence générale pour les solutions gratuites et open source ; hébergement payant possible.

## Corpus et riwāya
- Choix utilisateur entre Hafs et Warsh.
- Corpus validés : texte arabe Hafs, texte arabe Warsh, translittération, traduction française et anglaise.
- Ne pas rouvrir ce choix sans demande de l'utilisateur ou problème concret de fiabilité.
- Ne jamais mélanger Hafs et Warsh ni remplacer un audio Warsh par un audio Hafs.

## Audio
- Audio privé par défaut.
- Plusieurs récitateurs Hafs ; plusieurs récitateurs Warsh après vérification.
- Téléchargement hors ligne des passages choisis.
- Segments : verset, sourate ou plage personnalisée.
- Architecture multi-source et vérification de chaque enregistrement ; chercher d'abord une source institutionnelle pour Warsh.
- Qualité cible évoquée : 128 kb/s lorsque disponible, sans garantie pour toutes les sources.
- EveryAyah, QuranicAudio et AlQuranCloud ont été évoqués comme sources à examiner, pas approuvés automatiquement.

## Évaluation
- Autoévaluation et évaluation indépendante du responsable ; données conservées séparément.
- Unité flexible : verset, groupe de versets ou plage personnalisée.
- Exactitude et fluidité sont séparées, chacune notée de 1 à 4.
- Aucune moyenne combinée ou note globale approuvée.
- Exactitude = fidélité au texte selon la riwāya, tenant compte du nombre et de la gravité des erreurs.
- Fluidité = continuité, hésitations, interruptions et blocages ; pas la vitesse ni la beauté de la voix.
- Une erreur spontanément corrigée peut être compatible avec 3/4 selon contexte.
- Pas de quota universel d'erreurs ; prendre en compte longueur du passage et nature des erreurs.
- Tajwid et prononciation hors de ces deux notes, module distinct possible plus tard.
- Notes manuelles dans le MVP ; reconnaissance vocale et correction automatique avancées plus tard.

### Gravité sémantique des erreurs d'exactitude (validé le 2026-10-26)
- Référence d'exactitude : texte arabe de la riwāya choisie.
- Référentiel sémantique : traduction retenue comme garde-fou (A) et jugement humain de l'évaluateur (B), B prioritaire. B désigne le responsable, ou l'utilisateur pour son autoévaluation.
- Grille par effet :
  - S1 : change le référent, la prédication, la négation, ou introduit un sens incompatible avec le texte attendu.
  - S2 : le sens global reste compatible, mais le texte n'est pas exact.
  - S3 : aucune forme ni sens concurrent n'apparaît.
  - S0 : aucune divergence textuelle ; relève de la fluidité.
- S1 doit être motivé.
- En cas de doute entre deux niveaux : S2 avec mention de réserve.
- En cas de doute sur la **note finale** d'exactitude ou de fluidité (entre deux niveaux 1-4) : **note inférieure**.

### Précisions exactitude (validé le 2026-11-02)
- **S1 majeure vs non-majeure** : Une S1 est considérée **majeure** si l'auditeur ne reconnaît plus le passage même avec le contexte (référent cœur du passage altéré, négation/prédication/référent principal ou sens contradictoire). Une S1 non-corrigée isolée et non-majeure reste soumise au plafond "S1 non corrigée → ≤ 2", modulable par la longueur du passage.
- **S3 envahissante** : Une S3 est considérée envahissante lorsqu'elle touche **≥ 25 % des mots/segments** du passage. Elle peut justifier une baisse sous 4 et, si très envahissante et répétitive, peut descendre jusqu'à **2** (même en l'absence de S1/S2).
- **Erreurs auto-corrigées** : Une erreur spontanément corrigée (avant aide) est prise en compte **uniquement dans le niveau S** et **ne doit pas** être comptée comme F2/F3. Un flag `auto_corrige` doit être tracé dans l'historique d'évaluation.
- **Garde-fou A** : Utiliser **français et anglais** selon préférence de l'utilisateur. En cas de comparaison, les deux peuvent être pris en compte. Appliquer avec précaution à Warsh (variantes possibles), B reste prioritaire. **Désaccord avéré entre A et B ne doit être motivé que s'il impacte le niveau S (S1/S2)**.
- **Articulation S/F** : Éviter tout double comptage entre exactitude et fluidité. seule la récitation désignée est notée, les reprises volontaires de travail ne sont pas évaluées.
- S2 et S3 restent des erreurs d'exactitude ; le niveau S ne détermine pas à lui seul la note sur 4.
- Les évaluations utilisateur et responsable restent séparées (décision existante).

### Échelle d'exactitude 1–4 (validée le 2026-10-26)
- 4 — Très fidèle : aucune S1/S2 ; S3 rares et isolées.
- 3 — Fidèle avec réserves : S2 isolées, S3 répétées, ou S1 isolée auto-corrigée avec sens final rétabli.
- 2 — Partiellement fidèle : S1 non corrigée isolée, S2 répétées, ou S3 envahissantes ; le sens global reste identifiable.
- 1 — Non fidèle : S1 non corrigées répétées, ou S1 majeure rendant le passage méconnaissable.
- Plafonds (maxima) : S1 non corrigée → ≤ 2 ; S2 → ≤ 3 ; S1 corrigée isolée → ≤ 3 ; S1 corrigée répétée → ≤ 2 ; S3 seule → ≤ 4, avec baisse possible si envahissante.
- « Isolé / répété / envahissant » s'apprécie relativement à la longueur du passage ; pas de quota universel.
- S1 majeure = change le cœur du passage, le référent principal, la négation, ou produit un sens contradictoire.
- La distribution relative à la longueur est le seul modulateur à l'intérieur des plafonds.
- Une S3 rare et isolée est tolérée en 4.

### Échelle de fluidité 1–4 (validée le 2026-10-26)
- Événements : F1 blocage ; F2 interruption/reprise ; F3 hésitation brève ; F0 aucun événement.
- **Différenciation F2/F3** : F3 = hésitation brève avec récupération immédiate, sans recommencer un mot, un syntagme ou le début d'un verset. F2 = interruption avec reprise (l'apprenant s'arrête et doit reprendre un mot, un syntagme ou le début d'un verset).
- 4 — Fluide : continuité stable ; au plus une F3 isolée ; aucune F1/F2.
- 3 — Globalement fluide : quelques F3, ou une F2 isolée ; continuité majoritaire ; aucune F1.
- 2 — Irrégulier : F3 répétées, F2 répétées, ou une F1 isolée surmontée ; continuité fréquemment rompue.
- 1 — Très interrompu : F1 répétées, F2 envahissantes, ou continuité non maintenue sans reprises/aides.
- Plafonds : F1 → ≤ 2 ; F1 répétées → 1 ; F2 → ≤ 3 ; F2 répétées → 2 ; F3 seule → ≤ 4 ; F3 répétées → 3 ; F3 envahissantes → 2.
- Une F3 isolée est tolérée en 4.
- « Isolé / répété / envahissant » s'apprécie relativement à la longueur ; pas de quota universel.
- Ne mesurent pas : vitesse, beauté de la voix, tajwid, prononciation.
- Les pauses naturelles et les reprises de souffle ne sont pas des hésitations.
- Les répétitions volontaires de travail ne sont pas évaluées ; seule la récitation désignée est notée.
- Une aide du responsable est tracée séparément ; **un blocage nécessitant une aide reste F1** (même si A1–A4 est utilisé).
- **Mode mémoire / lecture** : Seules les tentatives **de mémoire** (A0–A4) reçoivent des notes exactitude/fluidité. **A5** (lecture affichée/assistée) est **non évaluée en mémorisation** et compte uniquement comme pratique.

### Aides du responsable et notes (validé provisoirement le 2026-10-26, à confirmer par test)
- Taxonomie : A0 aucune ; A1 indice non textuel ; A2 repère textuel partiel ; A3 fourniture ponctuelle du texte ; A4 reprise guidée ; A5 affichage continu ou lecture.
- Exactitude : plafonnée par l'aide la plus intrusive — A0/A1 → 4 ; A2 → 3 ; A3/A4 → 2 ; A5 → non évaluée en mémorisation.
- **Règle stricte** : Le plafond effectif d'exactitude est **strictement** le minimum entre le plafond d'aide et les plafonds S, sans exception.
- Fluidité : régie par les événements F1/F2/F3 ; pas de plafond d'aide A1–A4. Un blocage nécessitant une aide reste **F1** même si A1–A4 est utilisé.
- A5 : enregistrée comme lecture assistée, sans notes de mémorisation ; compte uniquement comme pratique et **doit être exclu** de toute statistique de mémorisation.
- L'étiquette A0–A5 est affichée avec les notes et alimente l'adaptatif.
- L'autoévaluation déclare l'aide utilisée.
- **Protocole de test** : Minimum **25-30 récitations** avec **au moins 2 évaluateurs**, incluant **à la fois** auto-évaluation et évaluation par responsable, comparées séparément. Objectif : confirmer ou réviser les plafonds d'aide.
- Statut : validé provisoirement pour le MVP ; à confirmer par test réel et calibration des évaluateurs.

## Répétition adaptative
- Répétitions supplémentaires adaptées aux difficultés, et non nombre fixe.
- Facteurs : gravité/fréquence des erreurs, longueur du passage, réussite des tentatives suivantes.
- Répétitions immédiates distinctes de la révision espacée.
- Alerte de consolidation après des erreurs mineures corrigées spontanément ; plusieurs dizaines de répétitions peuvent être recommandées si nécessaire.
- Privilégier la récitation attentive de mémoire à la répétition mécanique.
- L'alerte ne bloque pas automatiquement la progression ; le passage peut rester prioritaire.

### Séance de consolidation (validée le 2026-10-26)
- Objet : stabiliser un passage fragile par répétitions attentives de mémoire, sans quota fixe.
- Déroulement : entrée avec recommandation adaptative ; préparation écoute/lecture non évaluée ; répétitions de travail ; au moins deux tentatives de validation A0 ; clôture.
- Critère de fin : deux tentatives consécutives A0 avec exactitude ≥ 3 et fluidité ≥ 3, sans S1 (même corrigée) ni F1 ; S2/S3 et F2/F3 isolés tolérés ; une S2 ou une F2 répétée au même endroit constitue une réserve.
- **Interruption / reprise** : En cas d'interruption (fatigue, sortie de l'app), reprendre au point où on en était, mais **refaire au minimum 1-2 tentatives A0** avant de réévaluer le critère de fin.
- **Échec répété** : Si plusieurs sessions de consolidation ne permettent pas d'atteindre le critère, la **segmentation** doit être **recommandée fortement** sans être forcée. L'utilisateur conserve le choix.
- **Séance supervisée** : Le critère de fin est **identique** à la séance individuelle.
- La recommandation de répétitions est une fourchette adaptative non bloquante ; l'arrêt est possible à tout moment.
- Évaluateur de référence : l'utilisateur en individuel, le responsable en supervisé ; les deux évaluations restent séparées.
- Effet : critère atteint → passage `consolidé` et entrée dans la révision espacée ; sinon reste `à consolider` et prioritaire.
- Données conservées : passage, date/durée, nombre de tentatives, aides, notes finales, critère atteint, motif d'arrêt.

### Répétition adaptative — recommandation (validée le 2026-10-26)
- Tentative = récitation de mémoire de l'unité (A0–A4) ; une tentative échouée compte comme tentative, pas comme réussite.
- Réussite de validation = tentative A0 avec exactitude ≥ 3, fluidité ≥ 3, sans S1 ni F1.
- Série validante = deux réussites consécutives ; la séance peut se clôturer dès qu'elle est atteinte.
- A5 = préparation, non comptée comme tentative.
- Facteurs : gravité/densité des S, longueur, niveau d'aide, historique.
- Bandes indicatives : B1 5–10 essais ; B2 10–20 ; B3 20–40 ; B4 40+ ou segmentation.
- **Segmentation** : proposée si **B4**, ou si **passage long avec erreurs concentrées**, ou si **échec après avoir atteint le haut de la fourchette**. L'utilisateur **peut refuser** mais avec **avertissement explicite**.
- Réussite rapide → bande inférieure à la séance suivante ; échec → bande supérieure ou segmentation ; deux échecs consécutifs → segmentation recommandée.
- B3/B4 → priorité élevée.
- Garde-fous : pas de quota bloquant ; arrêt possible ; récitation de mémoire, pas mécanique ; pause si la performance baisse ; pas de tajwid, vitesse ou beauté de la voix ; distinct de la révision espacée.
- Les seuils exacts des bandes et des fourchettes restent à calibrer par test.

### Révision espacée — calendrier (validée le 2026-10-26)
- Objet : prendre le relais après consolidation, sans remplacer la répétition adaptative.
- Échelle : J+1, J+3, J+7, J+14, J+30, J+60, J+120, J+240 ; plafond MVP J+240.
- Seules les révisions dues font avancer l'échelle ; **une révision anticipée est une pratique et ne change pas le calendrier** ; une révision manquée reste due, sans pénalité ni avancement automatique.
- La date suivante est calculée depuis la date réelle de la révision.
- Succès net : A0, exactitude ≥ 3, fluidité ≥ 3, aucune S1, aucune F1, pas de S2/F2 répétée au même endroit → étape suivante.
- **Succès avec réserve** : A0, ≥ 3/≥ 3, mais S1 corrigée isolée, S2/F2 répétée, ou aide A1/A2 → **même étape, sans avancement**.
- Échec : exactitude ≤ 2 ou fluidité ≤ 2, S1 non corrigée, F1, ou aide A3+ → passage `à consolider`, consolidation recommandée.
- Après consolidation réussie d'un échec : retour `consolidé` et reprise **deux étapes en arrière, minimum J+1**.
- **Priorisation des dus** : Parmi les passages dus le même jour, prioriser **`à consolider`** avant **`en révision`**.
- A5 : pratique, aucune mise à jour du calendrier.
- Le calcul utilise l'évaluation du responsable de séance (utilisateur en individuel, responsable en supervisé) ; l'autre évaluation reste séparée.
- Les valeurs de l'échelle et le recul de deux étapes restent à calibrer par test.

### États des passages (validée le 2026-10-26)
- Cinq états : `nouveau`, `en apprentissage`, `à consolider`, `consolidé`, `en révision`.
- `nouveau` : aucune séance commencée.
- `en apprentissage` : mémorisation initiale en cours ; peut durer plusieurs séances.
- `à consolider` : mémorisation faite mais critère non atteint, ou échec de révision ; priorité.
- `consolidé` : critère atteint ; en attente de la prochaine révision due (J+1 initial ou intervalle de reprise).
- `en révision` : au moins une révision due du cycle espacé effectuée ; calendrier actif.
- Transitions : `nouveau` → `en apprentissage` (première séance) ; `en apprentissage` → `consolidé` (critère atteint) ou `à consolider` (fin de phase sans critère) ; `à consolider` → `consolidé` (critère atteint) ou `en apprentissage` (reprise initiale confirmée) ; `consolidé` → `en révision` (première révision due réussie) ou `à consolider` (échec) ; `en révision` → `en révision` (succès net/réserve) ou `à consolider` (échec).
- A5, pratique anticipée et révision manquée ne changent pas l'état.
- Aucun passage manuel direct à `consolidé` sans critère.
- Actions manuelles limitées : démarrer/reprendre l'apprentissage, passer en consolidation, signaler une fragilité ; toutes journalisées.
- **Recommandations ignorées** : Ignorer une recommandation ne change pas l'état. L'action est journalisée avec horodatage et **peut être re-proposée à l'échéance suivante ou au prochain jour**. Un compteur de recommandations ignorées est conservé dans le journal/historique (non affiché de manière culpabilisante).
- Chaque changement est daté, motivé, et conserve les notes et aides.
- **Passage segmenté** : Chaque sous-unité suit ce modèle. Le **passage parent ne devient "consolidé" que lorsque TOUS les segments sont consolidés**. Si au moins un segment est "à consolider", le parent reste "à consolider". L'utilisateur peut refuser la segmentation proposée avec avertissement explicite.

### Séance d'apprentissage initial (validée le 2026-10-26)
- Objet : passer de `nouveau` à `en apprentissage`, puis préparer la consolidation.
- Phases : cadrage (unité ou segment, riwāya, audio disponible, découpage) ; écoute/lecture A5 non évaluée ; apprentissage par segments (avec texte puis de mémoire A0–A4) ; liaison du passage croissant ; évaluation de fin ; clôture.
- Les bandes B1–B4 restent réservées à la consolidation et ne s'appliquent pas à l'apprentissage initial.
- Pas de quota fixe ; **taille des segments adaptée automatiquement** selon la longueur du passage (ajustable par l'utilisateur) ; arrêt possible ; progression conservée.
- Évaluation de fin : une ou deux tentatives A0 sur l'unité travaillée ; notes exactitude/fluidité, événements S/F et aide ; **note finale = dernière tentative A0, strictement** (même si une tentative précédente était meilleure).
- Sortie : **aucune A0 → reste `en apprentissage`** (sans proposer automatiquement la consolidation) ; une A0 ou deux A0 non consécutives/avec réserve → proposer `à consolider` ; deux A0 consécutives ≥ 3/≥ 3 sans S1 ni F1 → proposer `consolidé`. L'utilisateur peut accepter ou continuer l'apprentissage.
- A5 non évaluée ; A1–A4 plafonnées ; seules les A0 comptent pour la sortie.
- Évaluations utilisateur et responsable séparées ; l'évaluation du responsable de séance pilote la recommandation.
- Données conservées : unité, segments, tentatives, aides, notes, S/F, décision, durée.
- Pour un passage segmenté, l'évaluation porte sur l'unité travaillée ; l'état du parent suit la règle "tous les segments consolidés".

### Évaluations - Riwāya (validé le 2026-11-02)
- **Facultatif partout** : Le champ `riwāya utilisée` doit pouvoir être renseigné à chaque évaluation (auto-évaluation comme évaluation par un tiers), mais jamais obligatoire. Vide autorisé.
- **Priorité** : Si la `riwāya indiquée` est renseignée, elle prime **toujours** sur la `riwāya dominante` observée.
- **Seuil de détection** : En l'absence d'indication, il faut **au moins 2 tentatives** récentes pour pouvoir identifier la `riwāya dominante`.
- **Hors grille S** : L'écart de riwāya ne doit **pas** impacter l'exactitude ou la fluidité. Seul le calendrier et les répétitions sont renforcés.
- **Impact sur le parcours** : Si un écart est détecté par rapport à la priorité ci-dessus, il doit impacter à la fois la consolidation et la révision espacée.
- **Rappel explicite** : Afficher un rappel clair à l'apprenant : *"Tu sembles avoir mélangé les riwāyas, reviens sur celle que tu utilises le plus."* en se référant à la riwāya prioritaire (indiquée si présente, sinon dominante).
- **Traçabilité** : Enregistrer `riwāya_indiquée`, `riwāya_dominante`, `écart_riwāya` (booléen) dans l'historique de l'évaluation.
- **Rapprochement des délais** : En cas d'écart de riwāya, rapprocher les délais de consolidation et de révision espacée selon l'exemple suivant : 5j → 3j, 7j → 5j, 21j → 15j. Pour les autres échéances, appliquer un rapprochement cohérent avec cet exemple (à calibrer par test si nécessaire).

### Périmètre du MVP (validée le 2026-10-26)
- Option B : cœur individuel + responsable léger.
- Socle inclus : mode individuel, téléphone prioritaire, lecture/séances/évaluations hors ligne avec synchronisation différée ; Hafs et Warsh ; sélection par verset/sourate/plage ; apprentissage initial, consolidation, révision espacée, cinq états, répétitions adaptatives ; évaluations manuelles exactitude/fluidité avec S/F et aides ; audio limité aux passages sélectionnés et vérifiés ; suivi simple des états, échéances et historique.
- Responsable léger : un responsable peut suivre plusieurs élèves par invitation ; évaluation indépendante séparée ; pas de gestion complète de groupe < 50 dans le MVP.
- Différé : groupes < 50 complets, rôles avancés, audio complet, reconnaissance vocale, correction automatique, tajwid, statistiques avancées, notifications complexes.
- Hypothèse : Hafs et Warsh inclus ; l'audio reste limité aux passages vérifiés.

### Évaluation du responsable (validée le 2026-10-26)
- Option C : deux modes, évaluation en direct sans audio intégré et évaluation différée avec audio partagé.
- Mode direct : le responsable entend la récitation en présentiel ou via un appel externe ; aucune récitation n'est enregistrée ni transmise dans l'application.
- Mode différé : l'élève enregistre une tentative et la soumet au responsable lié ; le responsable écoute puis évalue.
- Les évaluations utilisateur et responsable restent séparées.
- Les règles de consentement, d'accès, de conservation, de suppression et d'indépendance des deux évaluations restent à définir.

### Audio différé — cycle de vie (validée le 2026-10-26)
- Enregistrement explicite d'une tentative A0–A4 ; A5 non soumise pour évaluation ; pas d'enregistrement en arrière-plan.
- Pré-écoute, reprise et suppression avant envoi ; partage explicite à un responsable destinataire ; pas de partage automatique ni simultané à plusieurs destinataires.
- Annulation possible avant validation de l'évaluation.
- Hors ligne : enregistrement possible, envoi différé ; copie locale supprimée après envoi réussi.
- Accès limité à l'élève et au responsable destinataire ; authentification, chiffrement, aucun lien public, pas de téléchargement, pas de copie persistante chez le responsable, aucun service tiers.
- Écoute humaine uniquement ; pas de reconnaissance vocale ni d'analyse automatique ; journalisation des accès et suppressions.
- Audio supprimé **30 jours après l'évaluation** ; notes et métadonnées conservées ; les sauvegardes ne prolongent pas la durée ; suppression définitive après confirmation.
- Le cas d'une soumission non évaluée reste à confirmer.
- Indépendance : les deux évaluations sont saisies sans voir celle de l'autre ; le responsable voit le passage, la date et l'aide, mais pas l'autoévaluation ; l'élève ne voit l'évaluation du responsable qu'après validation.
- En session supervisée, l'évaluation du responsable pilote l'état et le calendrier ; en session individuelle, l'autoévaluation pilote.
- Pas de notifications push dans le MVP ; états « en attente » dans l'application ; le responsable peut demander un enregistrement ; l'élève peut soumettre sans demande.
- Anonymat optionnel dans les deux sens, au choix : soumission anonyme et/ou évaluation anonyme.
- Soumission anonyme : le responsable évalue sans voir l'identité de l'élève ; l'identité est révélée après validation ; le lien interne reste conservé pour le suivi.
- Évaluation anonyme : l'élève voit la note et les commentaires, mais pas l'identité du responsable ; la traçabilité interne est conservée.
- Anonymat d'affichage, pas anonymat absolu : la voix peut identifier une personne. Le choix est enregistré avec l'évaluation.
- Le choix anonyme/nominatif est explicite à chaque soumission et chaque évaluation ; défaut nominatif, modifiable dans le profil utilisateur. Aucun défaut caché.
- Pas de modification d'une soumission ou d'une évaluation après envoi (ni texte, ni notes, ni choix d'anonymat).
- Soumission non évaluée : relance quotidienne par notifications jusqu'à évaluation ou délégation ; pas de suppression automatique de l'enregistrement non évalué.

## Écrans et parcours MVP (validé le 2026-10-29)

### Écrans obligatoires
1. **Accueil / Tableau de bord** : passages dus aujourd'hui, en apprentissage, bouton nouvelle séance, résumé progression.
2. **Bibliothèque / Choix de passage** : liste sourates, toggle Hafs/Warsh persistant, sélection verset / groupe de versets / plage, indicateur audio disponible / à télécharger.
3. **Lecture simple** : navigation verset par verset, texte arabe (riwāya choisie), translittération, traduction FR/EN, bouton audio, téléchargement passage.
4. **Nouvelle séance — Cadrage** : choix du passage, type de séance (apprentissage / consolidation / révision), vérification audio, découpage par segment si long.
5. **Apprentissage initial** : écoute/lecture A5 non évaluée, apprentissage par segment (avec texte puis de mémoire A0–A4), liaison passage croissant, évaluation de fin (1 ou 2 tentatives A0).
6. **Consolidation** : préparation non évaluée, répétitions de travail, au moins 2 tentatives de validation A0, clôture critère atteint ou non.
7. **Révision espacée** : liste des révisions dues, passage en révision, saisie évaluation (A0, exactitude/fluidité, S/F, aide), résultat succès net / réserve / échec.
8. **Évaluation auto** : notes exactitude et fluidité (1–4), événements S et F, niveau d'aide A0–A5, déclaration d'aide, confirmation irréversible après envoi.
9. **Boîte responsable — Soumissions en attente** : liste soumissions non évaluées avec relances quotidiennes, écoute audio partagé, saisie évaluation indépendante (sans voir l'autoévaluation), mode direct sans audio dans l'app.
10. **Profil / Paramètres** : choix riwāya par défaut, défaut d'anonymat modifiable, préférences notifications/relances, état de synchronisation.

### Flux utilisateur principal
- Accueil → passage dû → Révision espacée → résultat (succès / échec → à consolider).
- Accueil → nouveau passage → Bibliothèque → Cadrage → Apprentissage initial → évaluation de fin → consolidé ou à consolider.
- Accueil → passage fragile → Consolidation → 2 tentatives A0 → critère atteint → consolidé + révision espacée, sinon reste à consolider.
- Responsable → Boîte en attente → écoute audio + évaluation indépendante → résultat envoyé après validation.

### Règles UX
- Téléphone priorité ; navigation au pouce ; actions principales en thumb-zone.
- Hors ligne d'abord pour lecture, séances, évaluations ; synchronisation différée et silencieuse.
- Un passage à la fois ; badge couleur par état (nouveau, en apprentissage, à consolider, consolidé, en révision).
- Pas de modification après envoi (confirmation explicite avant validation).
- Relance quotidienne responsable pour soumission non évaluée jusqu'à évaluation ou délégation.
- Choix nominatif/anonyme explicite à chaque action ; défaut nominatif (profil).
- Indicateur de synchronisation sur l'accueil.

## Pile technique (validé le 2026-10-29)

### Contexte
Usage personnel d'abord, puis maximum 10 utilisateurs totaux sur 2 ans minimum. Pas de serveur obligatoire au démarrage.

### Pile allégée (MVP)
- **Application** : Flutter (iOS, Android, Desktop) — code unique, téléphone priorité, audio maîtrisé
- **Base locale** : SQLite (via Drift/sqflite) — états, évaluations, historique, offline natif
- **Corpus** : JSON embarqué (Hafs, Warsh, translittération, FR, EN) — lecture hors ligne, riwāya jamais mélangée
- **Audio** : fichiers locaux, téléchargement passages sélectionnés uniquement — privé par défaut, pas de serveur audio au MVP
- **Authentification** : optionnelle au démarrage (usage solo), email/mdp simple si plusieurs utilisateurs
- **Synchronisation** : export/import de sauvegarde (fichier JSON chiffré) ou sync paire-à-paire légère — pas de serveur central requis au MVP
- **Notifications relances** : badge in-app + notification locale — pas de push serveur
- **Hébergement** : aucun au démarrage ; petit VPS ultérieur si sync multi-appareils nécessaire

### Règles maintenues
- Hors ligne d'abord (lecture, séances, évaluations)
- Audio privé, pas d'enregistrement arrière-plan, suppression 30 j après évaluation (mode différé)
- Pas de modification après envoi
- Anonymat choix explicite, défaut nominatif
- Hafs/Warsh au choix, jamais mélangés
- Pas de gestion de groupes < 50 ni de rôles complexes au MVP (10 users max)

### Évolutivité à 2 ans (10 users)
Ajout ultérieur possible d'un backend léger (Node.js + SQLite/PostgreSQL sur VPS unique) avec sync outbox si besoin.

## Rôles et permissions (validé le 2026-10-29)

### Rôles définis (MVP)
- **Utilisateur / Élève** : gère ses propres passages, séances, évaluations auto, audio privé.
- **Responsable** : évalue les soumissions différées des élèves liés, suit leur progression, ne modifie pas les données de l'élève.
- Pas de rôle admin ni gestion de groupes complets au MVP (hors scope, différé).

### Permissions par rôle
| Action | Utilisateur (élève) | Responsable |
|--------|---------------------|-------------|
| Créer / modifier son propre profil (riwāya, anonymat défaut, paramètres) | ✅ | ❌ (sur son propre profil seulement) |
| Lire le corpus, choisir un passage, télécharger audio | ✅ | ✅ (lecture seule, ses propres passages) |
| Lancer une séance (apprentissage, consolidation, révision) | ✅ | ❌ |
| Saisir son autoévaluation (exactitude, fluidité, S, F, aide A0-A5) | ✅ | ❌ |
| Soumettre un enregistrement audio à un responsable | ✅ | ❌ |
| Évaluer une soumission d'élève (mode différé, audio partagé) | ❌ | ✅ (uniquement ses élèves liés) |
| Évaluer en direct (présentiel / appel externe, pas d'audio dans l'app) | ❌ | ✅ |
| Voir l'évaluation responsable d'un passage | ✅ (après validation) | ✅ (sa propre évaluation) |
| Voir l'autoévaluation de l'élève | ❌ | ✅ (sauf anonymat évaluation active : notes sans identité) |
| Inviter un élève / accepter une invitation | ❌ | ✅ |
| Retirer un élève de son suivi | ❌ | ✅ |
| Voir les états et échéances de ses élèves liés | ❌ | ✅ (lecture seule) |
| Modifier ou supprimer une évaluation déjà envoyée | ❌ | ❌ (pas de modification après envoi) |

### Multi-support (PC, Smartphone, Tablette)
- Même compte sur tous les appareils ; données stockées en local SQLite sur chaque appareil.
- Synchronisation différée : export/import de sauvegarde chiffrée (ou sync paire-à-paire légère).
- Audio local sur chaque appareil ; un enregistrement fait sur smartphone n'est pas automatiquement disponible sur PC (pas de serveur audio au MVP).
- Évaluations saisies sur l'appareil utilisé, synchronisées avec le reste des données.

### Lien Responsable ↔ Élève
- Le responsable génère une invitation (code ou lien) ; l'élève accepte.
- Un élève a un seul responsable à la fois ; un responsable peut suivre plusieurs élèves (max 10 au total dans l'app).
- Le retrait d'un élève coupe le lien ; les évaluations déjà faites restent conservées.

### Hors scope MVP
- Groupes < 50 complets avec rôles avancés.
- Notifications push serveur (badge in-app + notification locale uniquement).
- Audio partagé simultané à plusieurs destinataires.

## Mode responsable léger et audio différé (compléments MVP) (validé le 2026-11-02)

### Mode responsable léger
- **Invitation** : Le responsable génère un code ou un lien d'invitation depuis son appareil. L'élève l'accepte explicitement depuis le sien.
- **Cardinalité** : 1 élève = 1 responsable maximum. Un responsable peut suivre plusieurs élèves, dans la limite totale de 10 utilisateurs maximum sur l'application.
- **Acceptation/rejet** : L'élève doit accepter l'invitation pour que le lien soit actif.
- **Visibilité** : Le responsable voit les états des passages, les échéances, les soumissions en attente et l'historique des évaluations qu'il a réalisées pour ses élèves liés. Il ne voit pas les paramètres privés de l'élève, ni les autres responsables. L'élève ne voit l'évaluation du responsable qu'après validation de celle-ci.
- **Évaluation** : Deux modes (en direct présentiel/appel externe sans audio intégré dans l'app ; différé avec audio partagé depuis une soumission explicite). Les évaluations auto et responsable restent séparées.
- **Retrait** : Peut être initié par le responsable ou par l'élève. Coupure immédiate du lien. Les évaluations déjà faites restent conservées. Les états/échéances ne sont pas modifiés rétroactivement. Transfert non prévu au MVP.

### Audio différé
- **Consentement explicite** : À chaque soumission audio, confirmation indiquant clairement le destinataire (responsable lié) et qu'il sera écouté uniquement par celui-ci.
- **Accès limité** : Uniquement l'élève ayant soumis et le responsable destinataire. Aucun accès public, aucun partage simultané à plusieurs destinataires.
- **Suppression** : Audio supprimé **30 jours après l'évaluation effective**. Notes, métadonnées, `riwāya_indiquée`, `riwāya_dominante`, `écart_riwāya` et traçabilité sont conservées.
- **Soumission non évaluée** : Conservée sans suppression automatique à 30 jours. Relance **quotidienne in-app** jusqu'à évaluation ou délégation (badge in-app + notification locale uniquement, pas de push serveur au MVP).
- **Retrait du lien avant évaluation** : Si le lien est rompu alors qu'une soumission est en attente, l'enregistrement reste conservé localement le temps nécessaire et l'accès au responsable est coupé. Aucune suppression automatique silencieuse au MVP tant qu'il n'y a pas eu d'évaluation.
- **Sauvegardes** : Ne prolongent pas la durée de conservation.
- **Journalisation** : Soumission, envoi, écoute, évaluation, relance, retrait du lien et suppression effective sont journalisés avec horodatages.

## Collaboration OpenCode
- Aucun code avant validation explicite du cahier des charges et autorisation de commencer.
- Ne jamais contredire silencieusement une décision validée.
- Maintenir `PROJECT_STATUS.md` avec avancement, fichiers, décisions, erreurs et prochaines étapes.

## Évolution 2026-11-13 (validée)

### Contenus non arabes et riwāya
- **VALIDÉ** : les traductions FR/EN, la translittération et le wolof sont **désactivés en mode Warsh** tant qu'aucune source Warsh dédiée et vérifiée n'est disponible. Un message explicite indique que ces contenus ne sont pas disponibles pour cette riwāya ; le texte arabe Warsh reste affiché.
- Raison : la numérotation Warsh (6214) diffère de Hafs (6236) ; afficher des contenus indexés Hafs en Warsh violerait la règle « ne jamais mélanger Hafs et Warsh ».

### Translittération Unicode
- **VALIDÉ (approche)** : conversion « Tanzil nettoyée » — retirer les balises, convertir vers les caractères Unicode (ā, ī, ū, ḥ, ṣ, ḍ, ṭ, ẓ, ʿ, ʾ), sans modifier le texte arabe ni la source.
- **À VÉRIFIER** : la table de correspondance exacte (notamment `<u>th</u>` = dh, `<u><i>th</i></u>` = ẓ, `<u>Tha</u>`, `<u>thth</u>`, `<u>ss</u>`, `<u>dd</u>`) doit être validée sur un échantillon avant généralisation aux 6236 versets.
- Livrable : script reproductible, asset dérivé versionné + SHA-256, échantillon de validation.

### Audio — portée initiale
- **VALIDÉ** : premier lot = **sous-ensemble de validation** (ex. 3 sourates × 4 récitateurs Hafs + traductions FR/EN), avec manifeste, SHA-256 et script de téléchargement reprenable ; extension ultérieure.
- Récitateurs retenus pour le lot : Al-Sudais, Al-Afasy, Al-Hussary, Al-Hudhaifi (Hafs, verset par verset).
- Traductions audio : FR et EN (verset par verset), si disponibles et vérifiées.
- Aucun audio Warsh ni wolof dans ce lot ; licences à vérifier par l'utilisateur (responsabilité utilisateur).

## Historique
Toute modification ultérieure doit être datée et décrire l'ancienne décision, la nouvelle formulation et la raison. Ne pas supprimer l'historique.

- 2026-10-26 : ajout (sans remplacement) du référentiel sémantique A+B avec B prioritaire, de la grille S1/S2/S3/S0, de la motivation obligatoire pour S1 et de la règle « doute → S2 ». Aucune décision existante modifiée.
- 2026-10-26 : ajout de l'échelle d'exactitude 1–4 et de ses plafonds, y compris la tolérance d'une S3 rare en 4. Aucune décision existante modifiée.
- 2026-10-26 : ajout de l'échelle de fluidité 1–4 et de ses plafonds. Aucune décision existante modifiée.
- 2026-10-26 : ajout provisoire du modèle d'aide A0–A5 (plafonds d'exactitude, fluidité par F-événements, A5 lecture assistée). L'effet des aides n'est plus un point ouvert mais reste à confirmer par test. Aucune décision existante modifiée.
- 2026-10-26 : ajout du cadre de la séance de consolidation et de son critère de fin (deux A0 consécutives ≥ 3/≥ 3, sans S1 ni F1). Aucune décision existante modifiée.
- 2026-10-26 : ajout du modèle de recommandation de répétition adaptative (bandes B1–B4, fourchettes indicatives, segmentation, garde-fous). Les seuils restent à calibrer par test. Aucune décision existante modifiée.
- 2026-10-26 : ajout du calendrier de révision espacée (échelle J+1 à J+240, succès net/réserve/échec, retour `à consolider` puis reprise deux étapes en arrière après consolidation). Les valeurs restent à calibrer par test. Aucune décision existante modifiée.
- 2026-10-26 : ajout du modèle d'état des passages (cinq états, transitions, actions manuelles limitées, interdiction de passage manuel direct à `consolidé`). La règle d'état du parent segmenté reste à préciser. Aucune décision existante modifiée.
- 2026-10-26 : ajout de la séance d'apprentissage initial (phases, évaluation de fin avec une ou deux A0, sortie vers `à consolider` ou `consolidé`, absence de bandes B1–B4). La taille par défaut des segments reste à préciser. Aucune décision existante modifiée.
- 2026-10-26 : ajout du périmètre MVP option B (cœur individuel + responsable léger). Les groupes < 50 complets, l'audio complet et les fonctions avancées sont différés. Aucune décision existante modifiée.
- 2026-10-26 : ajout de l'option C pour l'évaluation du responsable (en direct sans audio intégré, et différée avec audio partagé). Les règles de consentement, d'accès, de conservation et d'indépendance restent à définir. Aucune décision existante modifiée.
- 2026-10-26 : ajout du cycle de vie de l'audio différé (enregistrement explicite A0–A4, partage consenti, accès limité, suppression 30 jours après évaluation, notes conservées, évaluations à l'aveugle). Le cas non évalué et le périmètre de l'anonymat restent à préciser. Aucune décision existante modifiée.
- 2026-10-26 : ajout de l'anonymat optionnel dans les deux sens (soumission anonyme avec révélation après validation, évaluation anonyme avec traçabilité interne). Le défaut et les règles de modification/révélation restent à fixer. Aucune décision existante modifiée.
- 2026-10-29 : fixation du défaut d'anonymat (nominatif, modifiable dans le profil utilisateur), interdiction de modification après envoi, et relance quotidienne par notifications pour soumission non évaluée jusqu'à évaluation ou délégation. Aucune décision existante modifiée.
- 2026-11-02 : ajout des compléments MVP "Mode responsable léger et audio différé" (invitation/code, 1 élève/1 responsable max, plusieurs élèves, visibilité restreinte, deux modes d'évaluation, retrait sans effacer évaluations, suppression audio 30j après évaluation uniquement, conservation soumission non évaluée sans suppression auto, relance quotidienne in-app, journalisation). Aucune décision existante modifiée.
- 2026-11-02 : ajout règle "doute sur note finale exactitude/fluidité → note inférieure". Précision F2/F3, blocage avec aide reste F1, mode mémoire/lecture (A0-A4 notés, A5 non évalué en mémorisation). Aucune décision existante modifiée.
- 2026-11-02 : ajout des règles sur la riwāya dans les évaluations (facultative, priorité à l'indiquée, détection par >=2 tentatives si non indiquée, hors grille S, impact sur consolidation/révision espacée avec rapprochement 5j→3j, 7j→5j, 21j→15j, rappel explicite, traçabilité). Aucune décision existante modifiée.

- 2026-11-02 : ajout précisions exactitude (S1 majeure/isolée, S3 envahissante >=25%, auto-corrigé flag, garde-fou A FR+EN avec précaution Warsh, désaccord A/B motivé uniquement si impact S1/S2), modèle A0-A5 strict + protocole test (25-30 récitations, >=2 évaluateurs, auto+responsable), consolidation (interruption/reprise +2 tentatives A0, échec répété -> segmentation recommandée sans forcer, supervisé identique), répétition adaptative (segmentation B4/erreurs concentrées/échec après borne haute avec avertissement si refus), révision espacée (révision anticipée sans effet, réserve même étape, priorisation à consolider avant en révision), états/segmentés (parent consolidé uniquement si tous segments consolidés, recommandations ignorées journalisées/reproposées), apprentissage initial (segments adaptatifs, note finale = dernière A0, aucune A0 -> reste en apprentissage), MVP (accueil minimaliste, traductions/translittération non par défaut, A5 exclu stats mémorisation). Aucune décision existante modifiée.

- 2026-11-02 : ajout des sources corpus/audio retenues (Hafs texte = Tanzil Uthmani v1.1, CC BY 3.0 ; translittération = Tanzil ; audio Hafs = Islamic Network CDN, 1 à 3 récitateurs ; Warsh texte = KFGQPC inclus, audio Warsh différé ; traductions = Hamidullah FR + Pickthall EN, domaine public, et wolof fourni par l'utilisateur `wolof/quran_wolof.json`, droits confirmés). Alignement traduction/texte par `(sourate, ayah)` ; 20:46 absent côté wolof. Aucune décision existante modifiée.

- 2026-11-02 : validation du guide de calibration des évaluateurs (`docs/GUIDE_CALIBRATION_EVALUATEURS.md`) — banques de 20 à 30 cas par riwāya ; seuils de concordance : accord exact >= 80 %, kappa de Cohen >= 0.70, motivation S1 à 100 % ; recalibration au volume (1 cas de contrôle tous les 20 évaluations) ; désaccord persistant tranché par un 3e évaluateur neutre ; banque de calibration Warsh non incluse au MVP (audio Warsh différé). Reste à produire les banques de récitations réelles sourcées. Aucune décision existante modifiée.

- 2026-11-02 : validation du protocole de constitution des banques de références (`docs/PROTOCOLE_CONSTITUTION_BANQUE_REFERENCES.md`), Hafs uniquement (Warsh différé) — format audio WAV 16 bits/44,1 kHz ; durée max 60 s par cas ; consentement écrit et tracé (mineurs : accord du représentant légal) ; audio stocké hors dépôt, local et chiffré, avec manifeste + SHA-256 dans le dépôt ; conservation pendant l'usage de la banque avec revue annuelle et suppression sur retrait. Aucun contenu coranique stocké (coordonnées seulement). Aucune décision existante modifiée.

- 2026-11-11 : intégration du texte Warsh KFGQPC v30 fourni par l'utilisateur dans `data/warsh/` — 114 sourates, 6214 versets, pages 1..604, juz 1..30, SHA-256 consigné. Décision utilisateur « JSON seul s'il est complet » appliquée après vérification : le JSON est identique à l'octet près aux exports CSV/TXT/XML/HTML sur les 6214 lignes (hash canonique commun), et le SQL contient 6214 `INSERT` (id 1..6214). Seul `kfgqpc_warsh_v30.json` est conservé ; les 6 exports redondants sont supprimés, leurs hash archivés dans `data/README.md`. La numérotation Warsh est indépendante (6214 ≠ 6236 Hafs) : clé `(riwāya, sourate, ayah)`, aucun alignement Warsh/Hafs. Confirmation externe du décompte officiel KFGQPC encore à faire. Aucune décision existante modifiée.

- 2026-11-12 : intégration des traductions/translittération Tanzil (Hamidullah FR, Pickthall EN, `en.transliteration`) dans `data/translations/` (6249 lignes chacun, `sourate|ayah|texte`, SHA-256 consignés, logs dans `meta/`, conditions non commercial/attribution/texte non modifié). Arbitrages d’intégration validés : wolof 20:46 → afficher « traduction indisponible » (pas d’invention/décalage) ; Warsh KFGQPC 6214 utilisé comme **référence provisoire** (cohérence interne vérifiée, confirmation externe du décompte officiel à faire) ; audio Hafs **128 kbps par défaut, repli 64 kbps** ; **texte/JSON versionnés dans le dépôt, audio exclu** (téléchargement à la demande). Aucune décision existante modifiée.

- 2026-11-12 : **autorisation explicite de démarrer le développement** sur la base des décisions validées. Enregistrement des 5–8 premiers cas réels Hafs directement **in-app** (guidage de récitation, constitution progressive d'une banque de références audio). Guide de calibration intégré **in-app** ; tests/résultats de calibration **reportés à une phase ultérieure**. Décompte des versets **retenu/figé** : Hafs **6236**, Warsh **6214** (décompte médinois, Mushaf marocain). **Schéma de données validé et figé**. Aucune décision existante modifiée.

- 2026-11-13 : ajout de l'évolution validée — (1) contenus FR/EN/translittération/wolof **désactivés en Warsh** tant qu'aucune source dédiée vérifiée n'existe (correction du mélange Hafs/Warsh) ; (2) approche de translittération « Tanzil nettoyée » avec table de correspondance à valider sur échantillon ; (3) portée audio initiale limitée à un **sous-ensemble de validation** (ex. 3 sourates × 4 récitateurs Hafs + FR/EN), manifeste + SHA-256 + script reprenable. Aucune décision existante modifiée ; les arbitrages restants (Mushaf, PDF, UI/UX) restent ouverts.
