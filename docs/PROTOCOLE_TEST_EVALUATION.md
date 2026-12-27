# Protocole de test - Modèle d'aide A0-A5 et cas limites exactitude/fluidité

**Statut :** PROPOSITION - À valider par l'utilisateur  
**Date :** 2026-10-30  
**Objectif :** Valider le modèle d'aide A0-A5 provisoire ainsi que les cas limites des échelles d'exactitude et de fluidité avant de les figer définitivement. 

**Document compagnon :** `docs/GUIDE_CALIBRATION_EVALUATEURS.md` (exemples de référence par niveau S/F, règles d'arbitrage, métriques de concordance).


## 1. Contexte

Ce protocole se base sur les décisions déjà validées : 

- **Exactitude** : 1-4, grille S1-S3/S0, référentiel sémantique A (traduction-garde-fou) + B (jugement humain), B prioritaire. S1 doit obligatoirement être motivé. En cas de doute entre deux niveaux : S2 avec réserve.
- **Fluidité** : 1-4, événements F1-F3/F0. Ne mesure ni la vitesse, ni la beauté de la voix, ni le tajwid.
- **Aides** : A0-A5 provisoires (plafonds d'exactitude, fluidité régie par F, A5 lecture assistée non évaluée en mémorisation).
- **Règle absolue** : Ne jamais mélanger Hafs et Warsh. Un audio Warsh ne doit jamais être remplacé par un audio Hafs.


## 2. Objectifs du test

1. **Valider les plafonds d'aide** : Vérifier que le minimum entre plafond d'aide et plafonds S est cohérent avec la réalité.
2. **Affiner les cas limites** : Traiter les cas de S1 majeure, S3 envahissante, auto-correction, frontière F2/F3, blocage avec aide et mode mémoire/lecture.
3. **Calibrer les évaluateurs** : Assurer une application cohérente entre évaluateurs.
4. **Vérifier l'affichage** : S'assurer que le couple exactitude/fluidité avec l'étiquette A0-A5 est lisible.
5. **Décider** : Confirmer le modèle tel quel, ou le réviser avec des propositions concrètes.


## 3. Échantillon

### Composition
| Type | Quantité minimum | Détails |
| :-- | :-- | :-- |
| Hafs | 6 | Longueurs variées (court, moyen, long). Doit inclure au moins un passage avec auto-correction. |
| Warsh | 6 | Longueurs variées (court, moyen, long). Doit inclure au moins un passage avec auto-correction. |
| **Total** | **12** | Minimum. Peut être augmenté si les désaccords sont nombreux. | 

### Critères de sélection
- **Riwāya respectée** : Chaque récitation doit utiliser uniquement le texte de la riwāya choisie. Aucun mélange.
- **Scénarios obligatoires** : Au moins un cas avec aide (A1-A4), un cas avec blocage nécessitant une aide (F1), un cas d'erreur auto-corrigée, un cas de S3 envahissante et un cas de S1 isolée.
- **Longueurs représentatives** : Doit couvrir les différentes tailles susceptibles d'être utilisées en apprentissage initial et en consolidation.
- **Authentiques** : Privilégier des récitations réelles plutôt que simulées. 


## 4. Évaluateurs

| Rôle | Obligatoire | Règle |
| :-- | :-- | :-- |
| Utilisateur (autoévaluation) | Oui | Doit déclarer l'aide utilisée (A0-A5). Les évaluations utilisateur et responsable restent séparées. |
| Responsable (évaluation indépendante) | Oui | Évalue sans voir l'autoévaluation au moment de sa propre évaluation. |
| Évaluateur supplémentaire (calibration) | Recommandé | Utile en cas de désaccord persistant entre utilisateur et responsable. | 

**Règle :** Chaque récitation doit être évaluée indépendamment par au moins deux évaluateurs.


## 5. Grille d'évaluation

Pour chaque récitation, remplir les champs suivants : 

| Champ | Type | Notes |
| :-- | :-- | :-- |
| `unite` | Obligatoire | Verset/groupe de versets/plage personnalisée |
| `riwaya` | Obligatoire | `hafs` ou `warsh` (ne jamais vide) |
| `evaluateur` | Obligatoire | Identifiant de l'évaluateur |
| `mode` | Obligatoire | `memoire` ou `lecture` (à noter, effet sur notes à observer) |
| `aide` | Obligatoire | A0-A5 (déclarée/observée). Si A5 -> note de mémorisation non attribuée. |
| `s_events` | Obligatoire | S0-S3. Si S1 -> **motivation obligatoire**. |
| `f_events` | Obligatoire | F0-F3 |
| `exactitude` | Obligatoire (sauf A5) | 1-4 |
| `fluidite` | Obligatoire (sauf A5) | 1-4 |
| `auto_corrigee` | Optionnel | Oui/Non + description si oui |
| `desaccord_ab` | Optionnel | Description du désaccord entre traduction (A) et jugement humain (B) |
| `remarques` | Optionnel | Observations sur cas limite |
| `plafond_applique` | Optionnel | Plafond d'aide effectif utilisé oui/non et cohérent oui/non |


## 6. Déroulement du test

1. **Préparation** (par récitation) : Définir l'unité, la riwāya, le mode (mémoire/lecture) et si une aide est prévue/observée.
2. **Récitation/écoute** : Effectuer ou écouter la récitation. Ne pas mélanger les riwāya.
3. **Évaluation indépendante** : Chaque évaluateur remplit la grille sans consulter les autres.
4. **Confrontation** : Comparer les notes, les événements S/F, l'aide et les motivations (en particulier S1).
5. **Analyse des cas limites** : Se concentrer sur les scénarios obligatoires du point 3.
6. **Conclusion** : Pour chaque point, décider CONFIRMER ou RÉVISER avec proposition concrète.


## 7. Critères de décision

| Critère | Seuil pour CONFIRMER | Action si non atteint |
| :-- | :-- | :-- |
| **Cohérence des plafonds d'aide** | >= 90% des cas A1-A4 appliquent correctement le minimum(plafond aide, plafond S). | **RÉVISER** : Proposer ajustement des plafonds A1-A5 avec exemples. |
| **Motivation S1** | 100% des S1 sont motivés. | **RÉVISER** : Renforcer l'obligation ou clarifier la grille. |
| **Gestion du doute** | En cas de doute entre niveaux, règle "S2 avec réserve" appliquée de manière cohérente. | **RÉVISER** : Préciser la règle ou ajouter un guide. |
| **Cohérence entre évaluateurs** | Concordance sur exactitude et fluidité dans >= 80% des cas (±0 toléré si justification identique). | **RÉVISER** : Ajouter des exemples de référence à la grille. |
| **Fluidité vs aide** | F événements cohérents, plafond d'aide n'affecte pas les plafonds F. | **RÉVISER** : Clarifier l'articulation. |
| **A5** | Correctement enregistré comme lecture assistée, sans notes de mémorisation. | **RÉVISER** : Ajuster le comportement. |
| **Erreurs auto-corrigées** | Jugées de manière cohérente selon le contexte (sans double comptage). | **RÉVISER** : Préciser la règle. |


## 8. Livrable attendu

À l'issue du test, produire un document `docs/RAPPORT_TEST_EVALUATION_A0-A5.md` contenant : 

- **Synthèse** : CONFIRMÉ ou RÉVISÉ pour le modèle A0-A5
- **Tableau des résultats** : Pour chaque récitation, notes, désaccords et décision
- **Cas limites identifiés** : Avec propositions concrètes (sans modifier directement `DECISIONS_VALIDEES.md`)
- **Recommandations** : Si révision, liste des changements proposés à valider explicitement
- **Conclusion** : Proposition d'action (figer tel quel, ou mettre à jour après validation)


## 9. Notes importantes

- **Pas de modification des décisions validées** : Ce protocole teste, il ne décide pas. Toute modification devra faire l'objet d'une décision explicite et être tracée dans l'historique de `DECISIONS_VALIDEES.md`.
- **Respect absolu des riwāya** : Hafs et Warsh jamais mélangés. Vérification à chaque étape.
- **Évaluations séparées** : Ne jamais comparer l'autoévaluation avec celle du responsable avant que les deux ne soient terminées.
- **Traçabilité** : Tous les résultats doivent être conservés pour le rapport.
- **Calibration avant figement** : Ce test est requis avant de considérer le modèle A0-A5 comme définitif. 

