# Catalogue des sourates — sources et intégrité

Statut : **PROPOSITION — À VÉRIFIER** (métadonnées externes, licences non confirmées).

## Rôle

Ce dossier contient les snapshots bruts utilisés pour générer
`app/assets/catalog/surahs.json` (114 sourates : noms arabe/translittéré/FR/EN/wolof,
nombre de versets Hafs et Warsh, type de révélation).

Aucun texte coranique complet n'est stocké ici : uniquement des noms et des compteurs.

## Snapshots (téléchargés le 2026-11-13)

| Fichier | Source | SHA-256 |
|---|---|---|
| `alquran_surah.json` | `https://api.alquran.cloud/v1/surah` | `9EABBBDC27F9D37ACDF7B1823AED10061F8D655151DDA6760639D3A5DCE10DFB` |
| `quran_com_chapters_fr.json` | `https://api.quran.com/api/v4/chapters?language=fr` | `A1E3ED7B46D05717ABCC99A865D4AA0C372D39E46DEBD9FE95A5BF5A86B6B5C3` |

Sources locales (inchangées, hash de référence) :

| Fichier | SHA-256 |
|---|---|
| `data/hafs/tanzil-uthmani.xml` (Tanzil Uthmani v1.1, CC BY 3.0) | `203F0F1BF3158B1E5BE4AB9F8F6870E570AAB6D9A626FE6192A70B75D4AFE0FD` |
| `data/warsh/kfgqpc_warsh_v30.json` | `1AFD0C853E29DDFA0111731F45D46792D42D850F571B10931C31EEEC9EBD8CE3` |
| `wolof/quran_wolof.json` | `23051E83A4CDCEF95BCFEDD90408AEA6D8E9B369C7D99D09EDF73F3040DDD90B` |

## Sortie générée

- `app/assets/catalog/surahs.json` — 114 entrées, Hafs 6236, Warsh 6214.
- SHA-256 au moment de la génération :
  `70E98E969F2E34DEC19FAC26E46751D23A614AB061611231934F01C1880DC8E4`.
  Ce hash change à chaque régénération (champ `generated_at`).
- Générateur : `tool/build_surah_catalog.dart`.

## Régénération

```powershell
C:\src\flutter\bin\dart.bat run tool\build_surah_catalog.dart
```

Le script vérifie : 114 sourates, totaux 6236/6214, absence de noms FR/translittération
manquants, cohérence des compteurs Hafs avec l'API. Il échoue implicitement via les
avertissements affichés (aucun avertissement attendu).

## Points à vérifier

- **Licences** des snapshots AlQuranCloud et Quran.com : non confirmées ; ne pas
  redistribuer en production avant vérification.
- **Noms FR** : issus de la traduction du nom par Quran.com ; à relire.
- **Translittération EN** : `englishName` d'AlQuranCloud ; convention différente de la
  translittération Tanzil des versets (ā/ī/ū/ḥ…). Le catalogue n'est pas une
  translittération verset par verset.
- **Wolof** : `name_wolof` fourni par `wolof/quran_wolof.json` ; fiabilité à confirmer.
- **Type de révélation** : `Meccan`/`Medinan` (AlQuranCloud), repli `revelation_place`
  (Quran.com) ; à vérifier sur les cas limites.
- **Compteurs Warsh** : agrégés depuis `kfgqpc_warsh_v30.json` (6214) ; la répartition
  par sourate peut différer du Mushaf marocain imprimé.
