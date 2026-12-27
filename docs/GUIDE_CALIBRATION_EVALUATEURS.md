# Guide de calibration des évaluateurs — Hifz

**Statut :** VALIDÉ (2026-11-02) — décisions de cadrage fixées ; reste à produire les banques de récitations réelles.
**Date :** 2026-11-02
**Rôle :** document compagnon de `docs/PROTOCOLE_TEST_EVALUATION.md`.
**Objectif :** réduire la variabilité entre évaluateurs en fournissant (1) des exemples de référence par niveau S et F, (2) des règles d'arbitrage pour les cas limites, (3) une procédure de calibration avant et pendant l'usage.

> **Rappels non négociables**
> - Ne jamais générer de texte coranique de mémoire. Les exemples de référence doivent être construits à partir de récitations **réelles, sourcées et vérifiées** (provenance, riwāya, récitant, licence), jamais inventés.
> - Ne jamais mélanger Hafs et Warsh. Les banques d'exemples et les sessions de calibration sont **séparées par riwāya**.
> - B (jugement humain) reste prioritaire sur A (traduction garde-fou).
> - Ce guide ne modifie aucune décision validée ; il outille leur application.

---

## 1. Périmètre

Ce guide sert à :
- entraîner/formater un évaluateur (utilisateur ou responsable) ;
- harmoniser l'attribution des niveaux **S0–S3** (exactitude) et **F0–F3** (fluidité) ;
- harmoniser l'identification de l'**aide** (A0–A5) et l'application des plafonds ;
- mesurer la concordance inter-évaluateurs et détecter une dérive dans le temps.

Il ne définit pas les notes finales : celles-ci restent régies par `docs/DECISIONS_VALIDEES.md` (plafonds, doute → note inférieure, deux A0 consécutives, etc.).

---

## 2. Rappel synthétique des échelles (pour mémoire)

### 2.1 Exactitude (S0–S3)
- **S0** : aucune divergence textuelle (relève de la fluidité).
- **S3** : forme/sens concurrent absent ; divergence de forme mais sans sens concurrent.
- **S2** : sens global compatible, mais le texte n'est pas exact.
- **S1** : change le référent, la prédication, la négation, ou introduit un sens incompatible.

Règles associées (validées) :
- S1 doit être **motivée**.
- **S1 majeure** = l'auditeur ne reconnaît plus le passage même avec le contexte.
- **S3 envahissante** = touche **≥ 25 %** des mots/segments (peut descendre jusqu'à 2 si très envahissante/répétitive).
- **Erreur auto-corrigée** : comptée **uniquement en S**, jamais en F, avec flag `auto_corrige`.
- En cas de doute entre deux niveaux : **S2 avec réserve**.
- Plafonds : S1 non corrigée ≤ 2 ; S2 ≤ 3 ; S1 corrigée isolée ≤ 3 ; S1 corrigée répétée ≤ 2 ; S3 seule ≤ 4 (baisse possible si envahissante).

### 2.2 Fluidité (F0–F3)
- **F0** : aucun événement.
- **F3** : hésitation brève, récupération immédiate, **sans** recommencer un mot/syntagme/verset.
- **F2** : interruption avec **reprise** d'un mot, d'un syntagme ou du début d'un verset.
- **F1** : blocage (nécessite une aide ou interrompt la continuité).

Règles associées (validées) :
- Un blocage nécessitant une aide **reste F1** (même si A1–A4 est utilisé).
- Plafonds : F1 ≤ 2 ; F1 répétées → 1 ; F2 ≤ 3 ; F2 répétées → 2 ; F3 seule ≤ 4 ; F3 répétées → 3 ; F3 envahissantes → 2.

### 2.3 Aides (A0–A5)
- A0–A4 : niveaux d'aide croissants ; A5 = lecture assistée.
- Plafond exactitude = **min(plafond d'aide, plafond S)**.
- A5 : **aucune note de mémorisation**, exclu des statistiques de mémorisation.
- Une aide du responsable est tracée séparément.

> Les définitions complètes et les plafonds exacts font foi dans `docs/DECISIONS_VALIDEES.md`. En cas de divergence de ce rappel, c'est le document de décisions qui prime.

---

## 3. Banque d'exemples de référence

> La **constitution opérationnelle** de la banque (enregistrement, consentement, manifeste, contrôles) est décrite dans `docs/PROTOCOLE_CONSTITUTION_BANQUE_REFERENCES.md`.

### 3.1 Principes
- Chaque exemple est une **récitation réelle** (pas simulée si possible), **sourcée** et **autorisée**.
- Les exemples sont **hors des données de l'utilisateur** : ils servent à la formation et à la calibration, n'alimentent ni les états, ni les statistiques, ni le calendrier de révision.
- **Une banque par riwāya** : `hafs/` et `warsh/` séparés, sans réutilisation croisée. Aucun exemple Hafs ne sert à calibrer Warsh, et inversement.
- **Ne pas reproduire de texte coranique dans ce document.** Les exemples sont décrits par **motifs observables**, pas par citation.

### 3.2 Couverture minimale requise (proposition)
| Dimension | Couverture minimale |
|---|---|
| Niveaux S | au moins 2 cas par niveau S0, S2, S3 ; 3 cas S1 dont ≥1 majeure et ≥1 auto-corrigée |
| Niveaux F | au moins 2 cas par niveau F0, F2, F3 ; 2 cas F1 (dont 1 avec aide A1–A4) |
| Aides | 1 cas A1, 1 cas A2, 1 cas A3, 1 cas A4, 1 cas A5 |
| Longueurs | court, moyen, long (au moins 1 chacun par riwāya) |
| Riwāya | Hafs au MVP ; **Warsh différé au MVP** (banque séparée créée plus tard) |
| Cas limites | au moins : 1 S1 majeure, 1 S3 envahissante (≥25 %), 1 frontière F2/F3, 1 doute S2/S3, 1 blocage avec aide |

> **Validé (2026-11-02)** : **20 à 30 cas par riwāya** pour une première banque ; **Warsh différé au MVP**.

### 3.3 Fiche type d'un cas de référence
| Champ | Contenu |
|---|---|
| `id` | Identifiant unique (ex. `hafs-ref-014`) |
| `riwaya` | `hafs` ou `warsh` (jamais vide) |
| `source` | Fichier audio, URL/provenance, récitant, licence |
| `unite` | Verset / groupe / plage |
| `duree` | Durée approximative |
| `niveau_cible` | S attendu, F attendu, aide attendue |
| `motifs_observables` | Description neutre des marqueurs (voir §4), **sans citer le texte** |
| `piege` | Cas limite que ce cas illustre |
| `arbitrage` | Règle appliquée + justification de référence |
| `empreinte` | SHA-256 du fichier audio |
| `statut` | `brouillon` / `revu` / `validé pour calibration` |

### 3.4 Exemples par motifs observables (sans texte coranique)
> Les descriptions ci-dessous sont **génériques** : elles décrivent *ce que l'évaluateur observe*, pas le contenu révélé.

**Exactitude**
| Niveau | Motifs observables (exemples de référence à illustrer) |
|---|---|
| S0 | Débit régulier, aucune divergence textuelle perceptible ; les hésitations éventuelles relèvent de F, pas de S. |
| S3 | Substitution de forme/désinence, inversion de mots sans changer le sens, ajout/omission d'une particule non signifiante ; aucun sens concurrent. |
| S2 | Reformulation qui altère la précision (temps, pronom, liaison) sans contredire le sens global ; glissement lexical proche. |
| S1 (non majeure) | Modification isolée du référent, de la négation ou de la prédication, **récupérée ou non**, sans rendre le passage méconnaissable. |
| S1 majeure | Modification qui rend le passage méconnaissable même avec le contexte (référent principal, négation ou sens contradictoire) ; l'auditeur perd le fil. |
| S1 auto-corrigée | Erreur S1 suivie d'une reprise spontanée rétablissant le sens **avant toute aide** → comptée en S + flag `auto_corrige`, **pas** en F. |
| S3 envahissante | Accumulation de divergences de forme sur **≥25 %** des mots/segments → baisse possible sous 4, jusqu'à 2 si très envahissante. |

**Fluidité**
| Niveau | Motifs observables |
|---|---|
| F0 | Continuité stable, aucun arrêt ni hésitation notable. |
| F3 | Hésitation brève, reprise immédiate **sans** recommencer un mot/syntagme/verset. |
| F2 | Arrêt puis **reprise** d'un mot, d'un syntagme ou du début d'un verset. |
| F1 | Blocage franc : nécessite une aide ou rompt la continuité sans reprise immédiate. |
| Frontière F2/F3 | Le critère décisif est **recommencer ou non** un mot/syntagme/début de verset (voir §5.5). |

**Aides**
| Niveau | Motifs observables |
|---|---|
| A1 | Indice minimal (premier mot) ; reprise autonome. |
| A2 | Indice sur un segment ; reprise après coup. |
| A3 | Aide soutenue sur plusieurs mots/segments. |
| A4 | Aide quasi continue sur le passage. |
| A5 | Lecture assistée : **aucune note de mémorisation**. |

---

## 4. Règles d'arbitrage des cas limites

> Ces règles appliquent les décisions validées ; elles n'en créent pas de nouvelles.

1. **Doute entre niveaux** → retenir le niveau le **plus bas** (exactitude ou fluidité), avec mention de réserve.
2. **S1 majeure vs non-majeure** → tester la question : *« sans le contexte, l'auditeur reconnaît-il encore le passage ? »* Non → majeure.
3. **S1 auto-corrigée** → compter en S (avec flag), **ne pas** compter l'événement en F.
4. **S3 vs S2** → vérifier s'il existe un **sens concurrent** ; si oui → S2, sinon S3.
5. **S3 envahissante** → mesurer la proportion de mots/segments touchés ; **≥25 %** → envahissante.
6. **F2 vs F3** → y a-t-il **reprise** d'un mot/syntagme/début de verset ? Oui → F2 ; non → F3.
7. **F1 et aide** → un blocage avec A1–A4 **reste F1** (l'aide ne « rachète » pas la fluidité).
8. **A5** → aucune note de mémorisation ; exclu des statistiques de mémorisation ; ne pas le confondre avec A4.
9. **Désaccord A/B** → ne le motiver que s'il impacte S1/S2 ; B reste prioritaire.
10. **Warsh** → appliquer avec précaution les variantes (le garde-fou A peut diverger) ; ne jamais transposer un jugement Hafs.

---

## 5. Procédure de calibration

### 5.1 Formation initiale d'un évaluateur
1. Lire `docs/DECISIONS_VALIDEES.md` (sections exactitude, fluidité, aides) et ce guide.
2. Étudier la banque d'exemples de sa riwāya (`hafs/` ou `warsh/`).
3. Réaliser un **scoring à blanc** sur 5 cas déjà arbitrés (corrigé fourni).
4. Atteindre le seuil de concordance (§5.4) avant d'évaluer de vraies récitations.

### 5.2 Session de calibration
1. Sélectionner un lot de cas (mélange des niveaux, sans indication du niveau cible).
2. Chaque évaluateur note **indépendamment** et **à l'aveugle** (sans voir les autres ni l'autoévaluation).
3. Renseigner la grille (voir §6).
4. Collecter les grilles avant toute discussion.
5. Calculer les métriques (§5.4).
6. Réunion d'adjudication (§5.3).

### 5.3 Réunion d'adjudication
- Examiner **uniquement les cas divergents**.
- Pour chaque divergence : rappeler la règle applicable, statuer, documenter la décision de référence.
- Mettre à jour la fiche du cas (champ `arbitrage`).
- **Désaccord persistant** après discussion : tranché par un **3e évaluateur neutre** (validé 2026-11-02).
- Ne pas modifier les décisions validées ; si une règle manque, l'ajouter aux **points ouverts**.

### 5.4 Métriques et seuils (validés le 2026-11-02)
| Métrique | Calcul | Seuil retenu |
|---|---|---|
| Accord exact — exactitude | % de cas avec même note 1–4 | ≥ 80 % |
| Accord exact — fluidité | % de cas avec même note 1–4 | ≥ 80 % |
| Accord sur le niveau S dominant | % de cas avec même niveau S | ≥ 85 % |
| Accord sur les événements F | % de cas avec même niveau F | ≥ 80 % |
| Kappa de Cohen (exactitude) | accord corrigé du hasard | ≥ 0.70 |
| Kappa de Cohen (fluidité) | accord corrigé du hasard | ≥ 0.70 |
| Motivation S1 | % de S1 motivées | 100 % |

> **Validés (2026-11-02)** : accord exact ≥ 80 %, kappa de Cohen ≥ 0.70, motivation S1 à 100 %. Ils pourront être révisés uniquement après un test concret montrant un problème.

### 5.5 Suivi de la dérive
- Ré-évaluer un **échantillon de contrôle** déjà arbitré : **1 cas de contrôle tous les 20 évaluations** (validé 2026-11-02).
- Si la concordance chute sous le seuil → session de recalibration.
- Journaliser les sessions (date, participants, cas, métriques, décisions).

---

## 6. Grille d'évaluation (alignée sur le protocole)

Reprendre exactement les champs de `docs/PROTOCOLE_TEST_EVALUATION.md` §5 :
`unite`, `riwaya`, `evaluateur`, `mode`, `aide`, `s_events`, `f_events`, `exactitude`, `fluidite`, `auto_corrigee`, `desaccord_ab`, `remarques`, `plafond_applique`.

Ajouts pour la calibration :
| Champ | Rôle |
|---|---|
| `cas_ref_id` | Lien vers la fiche de référence |
| `confiance` | Faible / moyenne / élevée (auto-déclarée) |
| `regle_appliquee` | Règle d'arbitrage utilisée si cas limite |

---

## 7. Livrables et traçabilité
- **Banque de référence** : `docs/reference/` (ou stockage dédié) — fiches + audio + empreintes, séparés Hafs/Warsh.
- **Rapport de calibration** : date, participants, cas, métriques, divergences, décisions.
- Les exemples de référence et rapports **ne modifient pas** les données de l'utilisateur.

---

## 8. Ce qui reste à produire (données réelles)
- [ ] Constituer la banque Hafs (récitations réelles sourcées, droits vérifiés).
- [ ] Constituer la banque Warsh (idem, **sans** audio Warsh d'application au MVP : uniquement pour la calibration si une source autorisée existe).
- [ ] Rédiger les fiches de référence avec motifs observables (sans citer le texte).
- [ ] Faire arbitrer la banque par ≥ 2 évaluateurs.
- [ ] Figer les seuils après le premier test.

---

## 9. Décisions prises (2026-11-02)
1. **Taille des banques** : **20–30 cas** par riwāya.
2. **Seuils de concordance** : **accord exact ≥ 80 %**, **kappa de Cohen ≥ 0.70**, motivation S1 à **100 %**.
3. **Fréquence de recalibration** : **au volume — 1 cas de contrôle tous les 20 évaluations**.
4. **Arbitre des désaccords persistants** : **3e évaluateur neutre**.
5. **Banque Warsh** : **non au MVP** (audio Warsh différé) ; banque séparée à créer plus tard.

---

## 10. Historique
- 2026-11-02 : création (PROPOSITION). Guide compagnon du protocole de test ; exemples décrits par motifs, sans génération de texte coranique ; banques séparées Hafs/Warsh.
- 2026-11-02 : **validation** — 20–30 cas/riwāya ; seuils 80 % / kappa 0.70 / S1 100 % ; recalibration au volume (1/20) ; arbitre = 3e évaluateur ; **banque Warsh non au MVP**.
