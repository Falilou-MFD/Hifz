# Données — Provenance et intégrité

Ce dossier contient les **sources canoniques** utilisées par l'application. Ne jamais modifier un fichier source : conserver la version d'origine et sa licence.

## Arborescence
```
data/
  hafs/
    tanzil-uthmani.xml          # texte arabe Hafs (canonique)
  warsh/
    kfgqpc_warsh_v30.json       # texte arabe Warsh (canonique ; seul format conservé)
  translations/
    fr.hamidullah.txt           # traduction FR (Hamidullah, Tanzil)
    en.pickthall.txt            # traduction EN (Pickthall, Tanzil)
    en.transliteration.txt      # translittération EN (Tanzil)
    meta/
      fr.hamidullah.log.html
      en.pickthall.log.html
      en.transliteration.log.html
wolof/
  quran_wolof.json              # traduction/interprétation wolof (fournie par l'utilisateur)
```

## Sources enregistrées

### 1. Texte arabe Hafs — Tanzil Uthmani
| Champ | Valeur |
|---|---|
| Fichier | `data/hafs/tanzil-uthmani.xml` |
| Source | Tanzil Project — https://tanzil.net/download |
| Version | **1.1** (Uthmani) |
| Riwaya | Hafs 'an 'Asim |
| Format | XML UTF-8, `<sura index name><aya index text>` |
| Taille | 1 516 178 octets |
| SHA-256 | `203F0F1BF3158B1E5BE4AB9F8F6870E570AAB6D9A626FE6192A70B75D4AFE0FD` |
| Licence | CC BY 3.0 — copie verbatim autorisée, **modification interdite**, attribution + lien vers tanzil.net ; bloc de copyright inclus dans le fichier |
| Contrôles | 114 sourates ; **6236 ayahs** ; index contigus 1..N par sourate |

### 2. Texte arabe Warsh — KFGQPC v30 (fourni par l'utilisateur)
| Champ | Valeur |
|---|---|
| Fichier canonique | `data/warsh/kfgqpc_warsh_v30.json` |
| Source | Jeu « kfgqpc warsh v30 » fourni par l'utilisateur (titre HTML : *kfgqpc warsh v30 Data*) |
| Riwaya | Warsh 'an Nafi' |
| Format | JSON UTF-8, tableau de 6214 objets — **seul format conservé** |
| Champs | `id, jozz, page, sura_no, sura_name_en, sura_name_ar, line_start, line_end, aya_no, aya_text_unicode` |
| Taille | 2 866 147 octets |
| SHA-256 | `1AFD0C853E29DDFA0111731F45D46792D42D850F571B10931C31EEEC9EBD8CE3` |
| Contrôles | 114 sourates ; **6214 entrées** ; `id` contigus 1..6214 sans doublon ; `aya_no` contigus 1..N par sourate ; aucun doublon `(sourate, ayah)` ; aucun texte vide ; aucun caractère de contrôle/U+FFFD ; premier 1:1, dernier 114:6 ; pages 1..604 ; juz 1..30 |
| Complétude | **Vérifiée** : JSON identique **à l'octet près** aux exports d'origine CSV/TXT/XML/HTML (hash canonique commun `ca73acc4…` sur 6214 lignes) ; SQL = 6214 `INSERT` avec id 1..6214 dans l'ordre |
| Point de vigilance | **6214 versets ≠ 6236 Hafs** : divisions de versets différentes selon la riwāya. **Ne jamais aligner Warsh sur la numérotation Hafs.** |
| Statut | **Décompte 6214 retenu/figé** (décision 2026-11-12, décompte médinois/Mushaf marocain) ; cohérence interne vérifiée. |

**Traçabilité des exports d'origine (supprimés le 2026-11-11 après vérification de complétude)** :
| Fichier supprimé | Taille | SHA-256 (historique) |
|---|---|---|
| `kfgqpc_warsh_v30.xml` | 3 332 209 | `8B9F1DB01C2E0F257DABE315739880FA0D4E49D3AB8A62B70D07D48FAFCFA113` |
| `kfgqpc_warsh_v30.csv` | 1 804 035 | `DB28D1C67EF2C481D3AEB307B0340F7D5C6CFF89732D9D6DD92BD951649AB4EE` |
| `kfgqpc_warsh_v30.txt` | 1 791 213 | `B1C56E91373D341039A5568CEEFE401EF2ABDE42F913AEF5911A4B5DEE3E1CC8` |
| `kfgqpc_warsh_v30.sql` | 2 685 970 | `B1A25AF4A5CD0A50CA84FE90B1A41A78CF2EB12D122FF80E6F6178FFFB5864CB` |
| `kfgqpc_warsh_v30.html` | 4 165 536 | `B67D9299A58DC219912C5BB25230463D55B476ABDCC39F7638625EED81B43E80` |
| `kfgqpc_warsh_v30.xlsx` | 730 833 | `342929200C8B1D0C8FE25B858255157FB4A7FC894D679FE3335E04F87A58F337` |

> Le `xlsx` était un conteneur ZIP (non UTF-8 strict), non utilisé comme source de vérité.

### 3. Traduction wolof — fournie par l'utilisateur
| Champ | Valeur |
|---|---|
| Fichier | `wolof/quran_wolof.json` |
| Source | `Alxuraan.pdf` (577 pages) ; © Drouss - Weeru Koor 1441 h. / Mai 2020 ; droits confirmés par l'utilisateur (2026-11-02) |
| Langue | `wo`, script Latin |
| Format | JSON UTF-8 sans BOM |
| Taille | 1 855 670 octets |
| SHA-256 | `23051E83A4CDCEF95BCFEDD90408AEA6D8E9B369C7D99D09EDF73F3040DDD90B` |
| Riwāya | **non spécifiée** (`qiraat: null`) — ne jamais lui attribuer Hafs/Warsh |
| Contrôles | 114 sourates ; **6235 versets** ; aligné sur Tanzil **sauf 20:46 manquant**, aucun verset en trop |

> Le wolof suit la numérotation Hafs (6235/6236). Il ne doit **pas** être indexé sur la numérotation Warsh (6214).

### 4. Traductions et translittération — Tanzil (téléchargées 2026-11-12)
| Fichier | Source / ID | Taille | SHA-256 | Contrôles |
|---|---|---:|---|---|
| `data/translations/fr.hamidullah.txt` | Tanzil `fr.hamidullah` (Muhammad Hamidullah) | 948 096 o | `9834CFCD14B506A6C0223D86AC259E896F2BFB44C0823D83D827C27FFEA57F03` | 6249 lignes, 114 entrées `sura|1|`, UTF-8 |
| `data/translations/en.pickthall.txt` | Tanzil `en.pickthall` (M. M. Pickthall) | 864 918 o | `4AABBFA9D96796F5A6B0217D2C39DCE1A3084F772BF6F2650E37082A774E3CC7` | 6249 lignes, 114 entrées `sura|1|`, UTF-8 |
| `data/translations/en.transliteration.txt` | Tanzil `en.transliteration` | 1 044 894 o | `8C20D95E484534E921CD2E0D2546AAB7F5300090C0BD76697095B3CA1DB1E01D` | 6249 lignes, 114 entrées `sura|1|`, UTF-8 |

- Format : `sourate|ayah|texte` (alignement `(sourate, ayah)` sur numérotation Hafs/Tanzil). Logs : `data/translations/meta/`.
- Conditions Tanzil : usage non commercial, attribution/source conservée, texte non modifié.
- **Décision (2026-11-12)** : wolof 20:46 absent → afficher « traduction indisponible » (pas d’invention, pas de décalage).

## Sources non encore intégrées
- **Audio** : non stocké (téléchargement à la demande, Islamic Network CDN). **Décisions (2026-11-12)** : 128 kbps par défaut, repli 64 kbps ; texte/JSON versionnés dans le dépôt, audio exclu.

## Règles
- Ne jamais mélanger Hafs et Warsh.
- **Chaque riwāya a sa propre numérotation** : clé `(riwaya, sourate, ayah)`, jamais un index global commun. Warsh **6214 retenu/figé** (décompte médinois, Mushaf marocain) — **décision 2026-11-12**.
- Ne jamais corriger le texte de mémoire ; toute anomalie est **documentée**, pas réécrite.
- Conserver les blocs de licence/copyright des fichiers.
- Vérifier le SHA-256 après tout recopié/transfert.
