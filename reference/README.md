# Banque de références — Structure

**Statut :** préparation (protocole validé 2026-11-02). Aucune donnée réelle n'est encore présente.

## Arborescence
```
reference/
  README.md                 # ce fichier
  hafs/
    MANIFEST.csv            # index des cas (header + ligne d'exemple)
    audio/                  # audio local (hors dépôt si non autorisé ; jamais de nom de personne)
    fiches/                 # une fiche par cas, d'après docs/templates/FICHE_CAS_REFERENCE.md
  warsh/                    # vide — DIFFÉRÉ (audio Warsh non au MVP)
```

## Règles
- **Hafs uniquement** au MVP. La banque Warsh est différée.
- **Aucun texte coranique** stocké : uniquement des coordonnées (`sourate:ayah`).
- **Audio hors dépôt, chiffré** ; le dépôt contient le chemin local, l'empreinte `sha256` et les métadonnées.
- Noms de fichiers neutres : `hafs-<id>-<hash_court>.wav`.
- Un cas n'est `accepte` que si les critères d'acceptation du protocole sont remplis.

## Outils
- Consentement : `docs/templates/FICHE_CONSENTEMENT.md`
- Fiche de cas : `docs/templates/FICHE_CAS_REFERENCE.md`
- Protocole : `docs/PROTOCOLE_CONSTITUTION_BANQUE_REFERENCES.md`
- Guide de calibration : `docs/GUIDE_CALIBRATION_EVALUATEURS.md`

## Remplissage
1. Créer la ligne dans `hafs/MANIFEST.csv` (statut `brouillon`).
2. Créer la fiche dans `hafs/fiches/` à partir du modèle.
3. Faire évaluer par 2 évaluateurs, arbitrer si besoin, puis passer à `accepte`.
