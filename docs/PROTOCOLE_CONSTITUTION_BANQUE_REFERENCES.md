# Protocole de constitution de la banque de références — Hifz

**Statut :** VALIDÉ (2026-11-02) — 7 modalités opérationnelles fixées ; reste à produire les enregistrements réels.
**Date :** 2026-11-02
**Rôle :** opérationnalise `docs/GUIDE_CALIBRATION_EVALUATEURS.md` §3 (banque d'exemples de référence).
**Portée MVP :** **Hafs uniquement**. La banque **Warsh est différée** (audio Warsh non inclus au MVP).

> **Interdits absolus**
> - Ne jamais générer, corriger ou inventer de texte coranique de mémoire. On ne stocke que des **références de localisation** (ex. `sourate:ayah`), jamais du texte recopié.
> - Ne jamais mélanger Hafs et Warsh. Une banque = une riwāya.
> - Ne pas intégrer un enregistrement sans provenance, autorisation et consentement tracés.
> - Ces données servent à la calibration ; elles **n'alimentent pas** les états, notes, statistiques ou échéances de l'utilisateur.

---

## 1. Objectif

Constituer, à partir de **récitations réelles**, un jeu de cas de référence couvrant les niveaux S0–S3, F0–F3 et les aides A0–A5, afin de calibrer les évaluateurs selon les seuils validés (accord ≥ 80 %, kappa ≥ 0.70, S1 motivée à 100 %).

---

## 2. Rôles

| Rôle | Responsabilité |
|---|---|
| **Collecteur** | Enregistre/sélectionne, recueille consentement et métadonnées, calcule l'empreinte. |
| **Évaluateur-référent (×2)** | Note chaque cas indépendamment et à l'aveugle. |
| **Arbitre (3e évaluateur)** | Tranche les désaccords persistants (décision validée). |
| **Responsable des données** | Vérifie anonymisation, licences, rétention, suppression. |

Une personne peut cumuler des rôles, **sauf** évaluateur et arbitre sur le même cas sans traçabilité.

---

## 3. Structure de stockage (proposition)

```
reference/
  hafs/
    audio/            # fichiers audio (ou liens + empreintes si non versionnés)
    fiches/           # une fiche par cas (Markdown ou JSON)
    MANIFEST.csv      # index global (voir §7)
  warsh/              # vide au MVP (différé)
```

Règles :
- Le **texte coranique n'est pas stocké** ; seules des coordonnées (`sourate:ayah`, plage) sont conservées.
- **Audio hors dépôt** (stockage local), **chiffré** (validé 2026-11-02). Le dépôt ne contient que le chemin local + `sha256`.
- Noms de fichiers neutres : `hafs-<id>-<hash_court>.wav` (pas de nom de personne).

---

## 4. Couverture minimale (rappel du guide, Hafs)

| Dimension | Minimum |
|---|---|
| Niveaux S | 2 cas par S0/S2/S3 ; 3 cas S1 (dont ≥1 majeure, ≥1 auto-corrigée) |
| Niveaux F | 2 cas par F0/F2/F3 ; 2 cas F1 (dont 1 avec aide A1–A4) |
| Aides | 1 cas A1, A2, A3, A4, A5 |
| Longueurs | court, moyen, long |
| Cas limites | S1 majeure, S3 envahissante (≥25 %), frontière F2/F3, doute S2/S3, blocage avec aide |

Total cible : **20 à 30 cas** (validé 2026-11-02).

---

## 5. Protocole d'enregistrement (récitations réelles)

### 5.1 Avant l'enregistrement
1. Obtenir un **consentement explicite écrit et tracé** (voir §6) : usage pour calibration interne, stockage, durée, droit de retrait. Pour un **mineur**, accord obligatoire du représentant légal.
2. Attribuer un **identifiant anonyme** (`recitant-0001`), ne jamais utiliser le nom.
3. Choisir une **unité** (verset / groupe / plage) et noter ses coordonnées.
4. Vérifier la **riwāya** de la récitation (Hafs pour le MVP) ; en cas de doute, ne pas intégrer.

### 5.2 Enregistrement
- Environnement calme, micro constant, format **WAV 16 bits / 44,1 kHz** (validé 2026-11-02). Si la source est dans un autre format, conserver l'original et documenter.
- **Durée maximale : 60 s par cas** (validé 2026-11-02) ; découper les sessions plus longues (timestamps).
- Enregistrer une **récitation naturelle** : ne pas demander à l'apprenant de produire des erreurs. On **classe après coup** ce qui se produit réellement.
- Ne pas couper au milieu d'un mot ; conserver un court silence avant/après.
- Un fichier = un cas candidat (ou une session à découper, avec timestamps).

### 5.3 Après l'enregistrement
1. Écouter et vérifier l'audibilité (pas de saturation, bruit maîtrisé).
2. Calculer le **SHA-256** du fichier.
3. Renseigner la fiche et le manifeste (§7).
4. Faire noter le cas par **2 évaluateurs indépendants**, puis arbitrage si divergence.
5. Statuer : `accepté`, `à revoir`, `rejeté`.

---

## 6. Consentement et données personnelles

Le consentement doit préciser :
- l'usage : **calibration interne des évaluateurs** ;
- la conservation : durée et lieu ;
- l'anonymisation : pas de nom, identifiant seulement ;
- le **droit de retrait** : suppression du cas sur demande ;
- pour un **mineur** : accord du représentant légal.

Bonnes pratiques :
- Ne pas enregistrer d'informations personnelles parasites (noms, lieux).
- Accès limité aux personnes impliquées dans la calibration.
- Journaliser les demandes de suppression et les exécuter.

**Modalités validées (2026-11-02)**
- **Consentement** : écrit et tracé (référence `consent_ref`), identifiant anonyme, droit de retrait.
- **Mineurs** : accord du représentant légal obligatoire.
- **Conservation** : durée d'usage de la banque, avec **revue annuelle** ; suppression sur demande de retrait.
- **Stockage** : local, **chiffré**, hors dépôt ; manifeste + `sha256` dans le dépôt.
- **Format audio** : WAV 16 bits / 44,1 kHz ; **durée max 60 s/cas**.

---

## 7. Manifeste — schéma et modèle

**Schéma des champs** (`MANIFEST.csv`)

| Champ | Obligatoire | Description |
|---|---|---|
| `id` | oui | Identifiant unique (`hafs-0001`) |
| `riwaya` | oui | `hafs` (Warsh vide au MVP) |
| `source_type` | oui | `enregistrement_propre` / `fourni` / `tiers_autorise` |
| `source_ref` | oui | Référence de provenance (session, auteur, lien) |
| `recitant_id` | oui | Identifiant anonyme |
| `licence` | oui | Licence/consentement (référence du document) |
| `consent_ref` | oui | Identifiant du consentement |
| `audio_file` | oui | Chemin local (ou vide si non versionné) |
| `sha256` | oui | Empreinte du fichier |
| `format` | oui | Ex. `wav/16/44100` |
| `duration_s` | oui | Durée en secondes |
| `unite_type` | oui | `verset` / `groupe` / `plage` |
| `unite_ref` | oui | Coordonnées `sourate:ayah[-ayah]` (jamais le texte) |
| `mode` | oui | `memoire` / `lecture` |
| `aide_observee` | oui | `A0`–`A5` |
| `s_events` | oui | Niveau S dominant observé |
| `f_events` | oui | Niveau F dominant observé |
| `niveau_s_cible` | oui | Niveau S attendu (référence) |
| `niveau_f_cible` | oui | Niveau F attendu (référence) |
| `motifs` | oui | Description neutre des marqueurs (sans citer le texte) |
| `piege` | non | Cas limite illustré |
| `arbitrage` | non | Règle appliquée + justification |
| `eval_1`, `eval_2`, `eval_3` | oui/oui/non | Identifiants des évaluateurs |
| `statut` | oui | `brouillon` / `revu` / `accepte` / `rejete` |
| `date_creation` | oui | Date (ISO) |
| `date_revue` | non | Date (ISO) |
| `notes` | non | Remarques |

**Modèle de ligne (placeholders, aucun contenu coranique)**

```csv
id,riwaya,source_type,source_ref,recitant_id,licence,consent_ref,audio_file,sha256,format,duration_s,unite_type,unite_ref,mode,aide_observee,s_events,f_events,niveau_s_cible,niveau_f_cible,motifs,piege,arbitrage,eval_1,eval_2,eval_3,statut,date_creation,date_revue,notes
hafs-0001,hafs,enregistrement_propre,session-2026-11,hafs-rec-0001,lig-2026-11-01,consent-0001,reference/hafs/audio/hafs-0001-ab12cd34.wav,<sha256>,wav/16/44100,45,plage,<sourate:ayah-ayah>,memoire,A0,S0,F0,S0,F0,"continuité stable, aucune divergence","","",eval-01,eval-02,,accepte,2026-11-02,,exemple de structure
```

> Le `motifs` décrit **ce que l'évaluateur observe** (ex. « hésitation brève sans reprise », « omission d'un mot puis reprise »), jamais le texte révélé.

---

## 8. Classification et fiche de référence

Pour chaque cas retenu :
1. Les **2 évaluateurs** notent indépendamment (S, F, aide, confiance).
2. On compare : accord exact, niveau S dominant, événements F.
3. Si désaccord persistant → **3e évaluateur** tranche.
4. On fige `niveau_s_cible`, `niveau_f_cible`, `motifs`, `arbitrage`.
5. On calcule/contrôle l'empreinte et on met le statut à `accepte`.

Critères d'acceptation d'un cas (« definition of done ») :
- provenance + consentement + licence tracés ;
- audio audible et empreinte enregistrée ;
- riwāya vérifiée (Hafs) et **non mélangée** ;
- fiche complète (motifs, cible S/F, arbitrage) ;
- au moins 2 évaluateurs + arbitrage si besoin ;
- aucune donnée personnelle directe.

---

## 9. Contrôles qualité

| Contrôle | Règle |
|---|---|
| Riwāya | Hafs uniquement ; aucun extrait Warsh dans la banque Hafs |
| Intégrité | `sha256` recalculé avant acceptation |
| Audibilité | pas de saturation/coupure ; bruit acceptable |
| Anonymat | aucun nom/lieu ; identifiant seulement |
| Couverture | matrice §4 respectée |
| Traçabilité | manifeste + fiche cohérents |

---

## 10. Déroulement recommandé

1. Valider ce protocole (et les points ouverts §11).
2. Préparer le formulaire de consentement et la structure `reference/hafs/`.
3. Enregistrer un premier lot (5–8 cas) couvrant S0/F0 et un cas limite.
4. Calibrer les 2 évaluateurs sur ce lot (seuils du guide).
5. Étendre jusqu'à 20–30 cas en couvrant toute la matrice.
6. Geler la banque v1 et lancer le test A0–A5 (`docs/PROTOCOLE_TEST_EVALUATION.md`).

---

## 11. Décisions prises (2026-11-02)
1. **Format audio** : WAV 16 bits / 44,1 kHz (conserver l'original si autre, documenté).
2. **Durée maximale** : 60 s par cas ; sessions longues découpées.
3. **Consentement** : écrit et tracé (identifiant anonyme, droit de retrait).
4. **Mineurs** : accord du représentant légal obligatoire.
5. **Stockage** : audio **hors dépôt**, local et **chiffré** ; manifeste + `sha256` dans le dépôt.
6. **Conservation** : durée d'usage de la banque + **revue annuelle** ; suppression sur retrait.
7. **Chiffrement** : stockage local chiffré (cohérent avec la sauvegarde chiffrée validée).

---

## 12. Historique
- 2026-11-02 : création (PROPOSITION). Protocole de constitution de la banque Hafs (Warsh différé) ; manifeste, consentement/anonymisation, contrôles, critères d'acceptation ; aucun contenu coranique stocké.
- 2026-11-02 : **validation des 7 modalités** — WAV 16/44,1 kHz ; 60 s/cas ; consentement écrit tracé ; accord du représentant légal pour mineurs ; audio hors dépôt chiffré + `sha256` ; conservation = usage + revue annuelle ; stockage chiffré.
