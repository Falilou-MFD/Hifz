# QUESTIONNAIRE_A_ARBITRER.md

> Ce document est à remplir directement. Réponds par lettre (A,B,C,D) ou par "Autre: ..." pour chaque question. 
> Les choix recommandés sont justifiés à partir des décisions déjà validées.

## 1) Évaluation et mémorisation - Exactitude (Priorité 1)

### 1.1 S1 majeure vs S1 non-majeure
**Q1.** Quand faut-il considérer une S1 comme "majeure" (menant à ≤ 1 ou rendant le passage méconnaissable) ?
- [ ] A) Uniquement si le sens du verset entier est inversé (négation/prédication/référent principal)
- [x] B) Si l'auditeur ne reconnaît plus le passage même avec contexte (référent cœur du passage altéré)
- [ ] C) Dès qu'il y a une S1 non corrigée, quelle que soit son ampleur
- [ ] D) Autre (préciser)

**Recommandation :** B - Cohérent avec "S1 majeure = change le cœur du passage, le référent principal, la négation, ou produit un sens contradictoire". À ne pas appliquer à la moindre S1, mais à l'impact global du passage.

**Q2.** Pour une **S1 non-corrigée isolée** (non-majeure), doit-on appliquer le plafond "S1 non corrigée → ≤ 2" systématiquement, ou peut-on le moduler par la longueur du passage ?
- [ ] A) Systématique (plafond strict)
- [ ] B) Modulation uniquement si passage très court
- [x] C) Modulation relative à la longueur (conforme à la décision existante)
- [ ] D) Autre (préciser)

**Recommandation :** C - Déjà validé ("La distribution relative à la longueur est le seul modulateur à l'intérieur des plafonds.")

### 1.2 S3 envahissante
**Q3.** Comment quantifier "S3 envahissante" pour justifier une baisse sous 4 ?
- [ ] A) Qualitatif uniquement (jugement de l'évaluateur)
- [ ] B) Seuil par densité (>= 1 S3 par verset en moyenne sur le passage)
- [x] C) Seuil par proportion (>= 25% des mots/segments touchés) 
- [ ] D) Autre (préciser)

**Recommandation :** C - Objectivable sans quota universel. À croiser avec "isolé/répété/envahissant s'apprécie relativement à la longueur".

**Q4.** Une **S3 envahissante** doit-elle pouvoir faire descendre la note en 2, ou uniquement en 3 maximum ?
- [ ] A) Uniquement jusqu'à 3
- [x] B) Jusqu'à 2 si très envahissante et répétitive
- [ ] C) Toujours plafonnée à 3 tant qu'il n'y a pas de S1/S2
- [ ] D) Autre (préciser)

**Recommandation :** B - Cohérent avec les plafonds existants (S3 seule → ≤ 4, baisse possible si envahissante).

### 1.3 Erreurs auto-corrigées
**Q5.** Pour une erreur **spontanément corrigée** (avant aide), comment doit-on la traiter vis à vis du double comptage exactitude/fluidité ?
- [x] A) Compter uniquement dans l'exactitude (niveau S) et **ne pas** compter comme F2/F3
- [ ] B) Compter comme légère perturbation fluidité (F3) ET prendre en compte dans S selon le niveau
- [ ] C) Ne compter que dans la fluidité, ignorer dans l'exactitude
- [ ] D) Autre (préciser)

**Recommandation :** A - Éviter le double comptage. Une correction spontanée montre une conscience de l'erreur et doit primer sur la pénalisation fluide.

**Q6.** Faut-il tracer explicitement "erreur auto-corrigée" (oui/non) dans l'historique d'évaluation ?
- [ ] A) Non, uniquement via S + F
- [x] B) Oui, un flag `auto_corrige` distinct
- [ ] C) Oui, mais uniquement pour les cas S1 auto-corrigées
- [ ] D) Autre (préciser)

**Recommandation :** B - Utile pour la calibration, le modèle d'aide et l'analyse des progrès sans alourdir la grille.

### 1.4 Garde-fou A (traduction)
**Q7.** Langue du garde-fou A à utiliser en priorité pour l'évaluation ?
- [ ] A) Français uniquement
- [ ] B) Anglais uniquement
- [x] C) Les deux (afficher selon préférence, comparer si désaccord)
- [ ] D) Autre (préciser)

**Recommandation :** C - Plus sûr, surtout pour les passages ambigus. Le jugement B reste prioritaire.

**Q8.** Le garde-fou traductionnel doit-il s'appliquer de la **même manière** à Warsh et à Hafs ?
- [ ] A) Oui, strictement identique
- [x] B) Avec précaution (certaines variantes Warsh peuvent avoir des nuances) mais B reste prioritaire
- [ ] C) Désactivé pour Warsh, seul B utilisé
- [ ] D) Autre (préciser)

**Recommandation :** B - Cohérent avec "ne jamais mélanger Hafs et Warsh". On ne remplace pas la référence, on reste prudent avec A.

**Q9.** En cas de **désaccord avéré entre A et B**, faut-il obligatoirement motiver le choix de B ?
- [ ] A) Non
- [ ] B) Oui, à chaque fois
- [x] C) Uniquement lorsque cela impacte le niveau S (S1/S2)
- [ ] D) Autre (préciser)

**Recommandation :** C - Allège la saisie tout en assurant la traçabilité sur les cas à impact.

## 2) Aides, mode mémoire/lecture, calibration (Priorité 1)

### 2.1 Modèle A0-A5
**Q10.** Le plafond d'exactitude par aide doit-il rester **strictement** minimum( plafond_aide, plafond_S ) ou y a-t-il des exceptions ?
- [x] A) Strictement
- [ ] B) Exceptionnellement si auto-corrigé immédiatement
- [ ] C) Exceptionnellement en auto-évaluation uniquement
- [ ] D) Autre (préciser)

**Recommandation :** A - Préserve l'intégrité du modèle déjà validé provisoirement.

**Q11.** Pour **A2** (repère textuel partiel), le plafond doit-il rester ≤ 3 ou peut-il descendre selon le contexte ?
- [x] A) Rester ≤ 3
- [ ] B) Descendre à ≤ 2 si repère très important
- [ ] C) À déterminer au cas par cas avec justification
- [ ] D) Autre (préciser)

**Recommandation :** A - Cohérent avec la validation provisoire. À réviser uniquement après test (Q21).

**Q12.** **A5** doit-il être complètement exclu de toute statistique de "mémorisation" (taux de réussite, progression) ?
- [x] A) Oui, uniquement pratique
- [ ] B) Oui, mais comptabilisé dans "temps de pratique"
- [ ] C) Non, peut rentrer dans certaines statistiques globales
- [ ] D) Autre (préciser)

**Recommandation :** A - Conforme à "A5 : enregistrée comme lecture assistée, sans notes de mémorisation ; compte comme pratique."

### 2.2 Protocole de test A0-A5
**Q13.** Combien de récitations minimum pour valider/dévalider le modèle A0-A5 ?
- [ ] A) 10-15
- [x] B) 25-30 (avec au moins 2 évaluateurs)
- [ ] C) 50+ sur plusieurs jours
- [ ] D) Autre (préciser)

**Recommandation :** B - Suffisant pour repérer des tendances sans sur-dimensionner.

**Q14.** Le test doit-il inclure **à la fois** auto-évaluation et évaluation par responsable ?
- [ ] A) Uniquement auto-évaluation
- [ ] B) Uniquement responsable
- [x] C) Les deux séparément et comparés
- [ ] D) Autre (préciser)

**Recommandation :** C - Important vu que les deux sont séparées et ont des rôles différents.

## 3) Consolidation, répétition adaptative, segmentation (Priorité 1)

### 3.1 Séance de consolidation
**Q15.** Après **interruption** d'une séance de consolidation (fatigue, sortie de l'app), faut-il reprendre au même point ou recommencer la phase de validation ?
- [ ] A) Reprendre exactement au même point
- [ ] B) Recommencer les répétitions de travail (sans exiger à nouveau tout depuis zéro)
- [x] C) Refaire au minimum 1-2 tentatives A0 avant de réévaluer le critère
- [ ] D) Autre (préciser)

**Recommandation :** C - Équilibre entre continuité et fraîcheur de l'évaluation.

**Q16.** En cas **d'échec répété** en consolidation (plusieurs sessions sans atteindre le critère), faut-il forcer une **segmentation** ou uniquement la recommander ?
- [ ] A) Forcer systématiquement
- [x] B) Recommander fortement, mais laisser le choix à l'utilisateur
- [ ] C) Forcer uniquement après 3 sessions infructueuses
- [ ] D) Autre (préciser)

**Recommandation :** B - Conforme à "la recommandation est une fourchette adaptative non bloquante".

**Q17.** En **séance supervisée** (avec responsable), le critère de fin (2x A0 consécutives ≥3/≥3, sans S1 ni F1) doit-il être **identique** à celui de l'individuel ?
- [x] A) Identique
- [ ] B) Plus strict
- [ ] C) Plus souple (responsable peut valider autrement)
- [ ] D) Autre (préciser)

**Recommandation :** A - Cohérent avec "les deux évaluations restent séparées" mais le critère objectif devrait rester le même.

### 3.2 Bandes B1-B4 et segmentation
**Q18.** Quand **B4** est atteint ou dépassé, la segmentation doit-elle être :
- [ ] A) Toujours proposée en priorité
- [ ] B) Proposée si erreurs concentrées sur un petit sous-groupe
- [ ] C) Proposée si échec après avoir atteint le haut de la fourchette
- [x] D) Combiner B4, passage long avec erreurs concentrées, ou échec après la borne haute

**Recommandation :** D - Conforme à la décision existante.

**Q19.** Pour un **passage segmenté**, quel doit être le comportement de l'état du **parent** ?
- [ ] A) Le parent reste dans l'état du plus avancé des segments
- [x] B) Le parent devient "consolidé" uniquement quand **tous** les segments sont consolidés
- [ ] C) Le parent devient "à consolider" si **au moins un** segment est "à consolider"
- [ ] D) Autre (préciser)

**Recommandation :** B - Logique la plus cohérente pour un passage entier. À confirmer.

**Q20.** L'utilisateur peut-il **refuser** une segmentation proposée et continuer avec le passage entier ?
- [ ] A) Oui, systématiquement
- [x] B) Oui, mais avec un avertissement explicite
- [ ] C) Non, si B4 atteint
- [ ] D) Autre (préciser)

**Recommandation :** B - Respecte "l'utilisateur peut refuser" tout en l'informant des implications.

## 4) Révision espacée, états, apprentissage initial (Priorité 1)

### 4.1 Révision espacée
**Q21.** Après un **échec** de révision menant à "à consolider" puis consolidation réussie, le retour doit-il être **exactement -2 étapes** ou peut-il être **minimum J+1** avec ajustement ?
- [ ] A) Exactement -2 étapes (conforme à la décision)
- [x] B) Minimum J+1 (ne jamais reculer en dessous de J+1)
- [ ] C) -1 étape si succès très solide en consolidation
- [ ] D) Autre (préciser)

**Recommandation :** B - "reprise deux étapes en arrière (minimum J+1)" déjà validé.

**Q22.** Des **passages dus le même jour** doivent-ils être triés par priorité ?
- [ ] A) Par ordre d'ajout
- [x] B) Par état ("à consolider" avant "en révision")
- [ ] C) Par ancienneté de l'échéance / difficulté
- [ ] D) Autre (préciser)

**Recommandation :** B - Met l'accent sur ce qui est le plus fragile.

**Q23.** Une **révision anticipée** (faite avant l'échéance) doit-elle :
- [x] A) Ne rien changer au calendrier
- [ ] B) Avancer le calendrier comme une révision réussie
- [ ] C) Possibilité au choix avec indication claire
- [ ] D) Autre (préciser)

**Recommandation :** A - Déjà validé "une révision anticipée est une pratique ; une révision manquée reste due, sans pénalité ni avancement automatique."

**Q24.** Pour le **succès avec réserve** (S1 corrigée isolée, S2/F2 répété, aide A1/A2), doit-on **forcer** le passage à rester à la même étape ou permettre un ajustement ?
- [x] A) Toujours même étape
- [ ] B) Même étape par défaut, mais peut bouger si très solide
- [ ] C) Peut avancer d'un demi-cycle si pas de répétition
- [ ] D) Autre (préciser)

**Recommandation :** A - Reste prudent, conforme à la décision.

### 4.2 Apprentissage initial
**Q25.** Taille par défaut des **segments** en apprentissage initial ?
- [ ] A) 1 verset
- [ ] B) 2-3 versets
- [x] C) Adaptatif selon longueur du passage (automatique)
- [ ] D) Autre (préciser)

**Recommandation :** C - Le plus flexible. L'utilisateur doit pouvoir ajuster.

**Q26.** La règle **"note finale = dernière tentative A0"** doit-elle s'appliquer **même** si une tentative précédente était meilleure ?
- [x] A) Oui, strictement
- [ ] B) Non, prendre la meilleure des tentatives A0
- [ ] C) Prendre la meilleure si différence significative, sinon dernière
- [ ] D) Autre (préciser)

**Recommandation :** A - Déjà proposé comme règle à vérifier. À trancher définitivement.

**Q27.** Si aucune **A0** n'est faite en évaluation de fin, le passage doit-il rester **"en apprentissage"** sans proposer la consolidation ?
- [x] A) Oui
- [ ] B) Non, proposer quand même la consolidation avec avertissement
- [ ] C) Passer automatiquement en "à consolider"
- [ ] D) Autre (préciser)

**Recommandation :** A - Cohérent avec "aucune A0 → reste `en apprentissage`"

### 4.3 Recommandations ignorées
**Q28.** Quand l'utilisateur **ignore** une recommandation (consolidation/segmentation), faut-il la **re-proposer** ?
- [ ] A) Non, plus jamais
- [x] B) Oui, à l'échéance suivante ou au prochain jour
- [ ] C) Oui, uniquement si la situation se dégrade
- [ ] D) Autre (préciser)

**Recommandation :** B - Déjà indiqué "vérifier la règle de re-proposition à l'échéance suivante".

**Q29.** Faut-il **afficher un compteur** des recommandations ignorées ?
- [ ] A) Non
- [ ] B) Oui, visible dans le détail du passage
- [x] C) Oui, uniquement dans le journal/historique
- [ ] D) Autre (préciser)

**Recommandation :** C - Discret, sans culpabiliser l'utilisateur.

## 5) MVP, responsable léger, audio différé (compléments)

### 5.1 MVP
**Q30.** Quelles **traductions** afficher par défaut dans le lecteur ?
- [ ] A) Français uniquement
- [ ] B) Anglais uniquement  
- [ ] C) Les deux (toggle)
- [x] D) Aucune par défaut, selon choix utilisateur
- [ ] E) Autre (préciser)

**Recommandation :** D - Le plus flexible. À permettre le choix dans les paramètres.

**Q31.** Faut-il afficher la **translittération** par défaut ?
- [ ] A) Oui
- [x] B) Non
- [ ] C) Selon riwāya (Warsh/Hafs) - à décider
- [ ] D) Autre (préciser)

**Recommandation :** B - Mieux de la laisser optionnelle (téléchargeable selon arbitrage).

**Q32.** **Statistiques initiales** à afficher dans l'accueil/tableau de bord ?
- [ ] A) Uniquement passages dus + états
- [ ] B) + nombre de passages consolidés/en révision
- [ ] C) + streak/jours consécutifs
- [x] D) Minimaliste (A) pour le MVP
- [ ] E) Autre (préciser)

**Recommandation :** D - Rester minimaliste, ajouter plus tard.

### 5.2 Responsable léger
**Q33.** Un **responsable** peut-il refuser une invitation ?
- [x] A) Non (seul l'élève accepte)
- [ ] B) Oui
- [ ] C) Ni l'un ni l'autre, uniquement générer/annuler par le générateur
- [ ] D) Autre (préciser)

**Recommandation :** A - Cohérent avec "l'élève l'accepte explicitement". L'invitation est générée par le responsable mais l'acceptation est côté élève.

**Q34.** Après **retrait du lien**, le responsable peut-il encore voir l'**historique complet** des évaluations qu'il a faites ?
- [x] A) Oui, dans son propre historique
- [ ] B) Non, tout est masqué
- [ ] C) Uniquement les métadonnées (date/passage) sans détails
- [ ] D) Autre (préciser)

**Recommandation :** A - "Les évaluations déjà faites restent conservées" (déjà validé). Chaque partie garde sa propre trace.

**Q35.** Peut-on avoir un **changement de responsable** hors MVP (transfert) ?
- [ ] A) Oui, avec approbation des deux
- [x] B) Non, uniquement retrait + nouvelle invitation
- [ ] C) Oui, mais transfère tout l'historique
- [ ] D) Autre (préciser)

**Recommandation :** B - "Transfert non prévu au MVP" déjà validé.

### 5.3 Audio différé
**Q36.** Lors du **retrait du lien avant évaluation**, doit-on afficher un message explicite à l'élève ?
- [ ] A) Non
- [x] B) Oui, "Le lien avec ton responsable a été rompu. Cette soumission ne sera pas évaluée dans l'application."
- [ ] C) Oui, mais sans détails
- [ ] D) Autre (préciser)

**Recommandation :** B - Transparence sans créer de pression.

**Q37.** Les **relances** quotidiennes doivent-elles être visibles uniquement sous forme de **badge** ou aussi sous forme de **notification locale** ?
- [ ] A) Badge in-app uniquement
- [ ] B) Notification locale uniquement
- [x] C) Badge + notification locale (conforme aux décisions)
- [ ] D) Autre (préciser)

**Recommandation :** C - Déjà validé "badge in-app + notification locale uniquement".

**Q38.** Faut-il permettre à l'élève de **retirer** lui-même une **soumission non évaluée** ?
- [ ] A) Oui, à tout moment avant évaluation
- [x] B) Non
- [ ] C) Oui, mais uniquement dans les 24h
- [ ] D) Autre (préciser)

**Recommandation :** B - À éviter pour ne pas perturber le suivi du responsable. S'il retire le lien, c'est déjà géré.

## 6) Hors ligne, synchronisation, sauvegarde (Priorité 4)

### 6.1 Ressources téléchargeables
**Q39.** Pour les **traductions/translittérations téléchargeables**, faut-il permettre le téléchargement par **langue** ou par **passage** ?
- [ ] A) Par langue entière
- [ ] B) Par passage/sourate uniquement
- [x] C) Les deux
- [ ] D) Autre (préciser)

**Recommandation :** C - Plus flexible selon l'usage.

**Q40.** Doit-on afficher l'**espace occupé** par les téléchargements dans les paramètres ?
- [ ] A) Non
- [x] B) Oui, total + par type (audio/traduction/translittération)
- [ ] C) Oui, uniquement total
- [ ] D) Autre (préciser)

**Recommandation :** B - Utile pour gérer l'espace.

### 6.2 Conflits et sauvegarde
**Q41.** Pour **last-write-wins**, faut-il quand même **notifier** l'utilisateur d'un conflit résolu ?
- [ ] A) Non, silencieux
- [x] B) Oui, notification discrète dans l'historique/sync
- [ ] C) Oui, uniquement pour les évaluations
- [ ] D) Autre (préciser)

**Recommandation :** B - Transparence sans alarmer.

**Q42.** Le fichier d'**export chiffré** doit-il obligatoirement demander un **mot de passe** ?
- [x] A) Oui, toujours
- [ ] B) Non, optionnel
- [ ] C) Obligatoire uniquement si données sensibles présentes
- [ ] D) Autre (préciser)

**Recommandation :** A - Prudence, même si usage personnel.

**Q43.** Faut-il permettre l'**import partiel** (restaurer uniquement certains éléments) ou **complète uniquement** ?
- [x] A) Complète uniquement (conforme à l'idée actuelle)
- [ ] B) Partiel dès le MVP
- [ ] C) Partiel plus tard
- [ ] D) Autre (préciser)

**Recommandation :** A - Plus simple et moins sujet aux incohérences.

### 6.3 Téléchargements incomplets
**Q44.** En cas de téléchargement interrompu, faut-il **reprendre automatiquement** ou **demander confirmation** ?
- [ ] A) Reprise automatique au prochain lancement/réseau
- [x] B) Demander confirmation à l'utilisateur
- [ ] C) Toujours manuel
- [ ] D) Autre (préciser)

**Recommandation :** B - Évite les téléchargements involontaires.

**Q45.** Les **fichiers partiels** doivent-ils être **supprimés automatiquement** après échec définitif ?
- [x] A) Oui
- [ ] B) Non, laisser l'utilisateur décider
- [ ] C) Supprimer après X jours
- [ ] D) Autre (préciser)

**Recommandation :** A - Évite l'encombrement.

## 7) Corpus et audio (Priorité 5)

### 7.1 Texte
**Q46.** Pour **Hafs**, quelle source unique privilégier en priorité pour le JSON embarqué ?
- [ ] A) Tanzil.net
- [ ] B) QuranComplex (si disponible)
- [ ] C) Autre à identifier
- [x] D) À laisser à investigation dans CORPUS_INVENTAIRE.md

**Recommandation :** D - Déjà prévu. À remplir lors de l'investigation.

**Q47.** Pour **Warsh**, le texte du Complexe Roi Fahd est-il jugé suffisant s'il n'y a **pas d'audio** au MVP ?
- [ ] A) Oui, texte uniquement
- [ ] B) Non, différer Warsh entier
- [x] C) Oui, mais marquer clairement "audio non disponible"
- [ ] D) Autre (préciser)

**Recommandation :** C - Cohérent avec les arbitrages (texte Warsh via Complexe Roi Fahd, pas d'audio MVP).

### 7.2 Audio
**Q48.** Parmi les récitateurs Hafs à envisager (max 3), faut-il prioriser :
- [ ] A) Un seul très connu
- [ ] B) Variété de styles (rapide/mesuré)
- [x] C) Disponibilité + licence claire "usage personnel uniquement"
- [ ] D) Autre (préciser)

**Recommandation :** C - La licence prime sur la popularité.

**Q49.** Faut-il exiger une **autorisation écrite/explicite** ou **"usage personnel uniquement" clairement indiqué** suffit ?
- [x] A) "Usage personnel uniquement" clairement indiqué suffit
- [ ] B) Autorisation écrite expresse exigée
- [ ] C) Selon source (plus strict pour redistribution)
- [ ] D) Autre (préciser)

**Recommandation :** A - Conforme à "Critère licence : usage personnel uniquement suffit pour le MVP".

**Q50.** Pour l'**échantillon d'écoute** avant intégration, combien de versets minimum ?
- [ ] A) 3-5 versets représentatifs
- [ ] B) 1 sourate courte complète
- [x] C) Au moins 10 versets dans différents endroits (début/milieu/fin)
- [ ] D) Autre (préciser)

**Recommandation :** C - Meilleur pour repérer des problèmes d'indexation/coupures.

## 8) Questions générales / approche

**Q51.** Préfères-tu qu'avant d'écrire le **schéma de données** (modèle entités/relations), on boucle **complètement** la Priorité 1 (notation/aides/consolidation/révision/états) ?
- [x] A) Oui, boucler Priorité 1 en entier
- [ ] B) Non, commencer schéma maintenant avec ce qui est déjà validé
- [ ] C) Schéma partiel + compléter au fur et à mesure
- [ ] D) Autre (préciser)

**Recommandation :** A - Évite les refactorisations majeures du schéma plus tard.

**Q52.** Veux-tu que je génère un **document de synthèse** après réception de tes réponses (décisions à ajouter dans DECISIONS_VALIDEES.md + mises à jour PROJECT_STATUS.md) ?
- [ ] A) Oui, automatiquement
- [ ] B) Non, je veux juste les appliquer directement
- [x] C) Demander confirmation avant chaque ajout
- [ ] D) Autre (préciser)

**Recommandation :** C - Plus sûr, conforme à "ne jamais transformer une proposition en décision validée sans accord explicite".

**Q53.** Y a-t-il des **contraintes techniques** à ajouter maintenant (tailles, formats audio précis, etc.) ou préfères-tu les laisser au moment de la conception détaillée ?
- [ ] A) Laisser au moment de la conception détaillée
- [ ] B) Définir maintenant au maximum
- [x] C) Définir uniquement ce qui est bloquant
- [ ] D) Autre (préciser)

**Recommandation :** C - Pragmatisme. Éviter de sur-spécifier trop tôt.
