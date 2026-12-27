# Intégration du corpus — Rapport de contrôle

**Date :** 2026-11-02 (Warsh 2026-11-11 ; FR/EN/translit + arbitrages 2026-11-12)
**Statut global :** Hafs, Warsh (texte), Wolof, FR, EN et translitteration integres/verifies ; audio en preparation (telechargement a la demande).
**Documents liés :** `docs/CORPUS_INVENTAIRE.md` (inventaire des sources), `data/README.md` (provenance/hash), `docs/GUIDE_CALIBRATION_EVALUATEURS.md`.

Légende : **FAIT** / **PARTIEL** / **BLOQUÉ** / **À FAIRE**.

---

## 1. Synthèse

| Élément | Source retenue | Statut | Preuve / reste à faire |
|---|---|---|---|
| Texte Hafs | Tanzil Uthmani v1.1 | **FAIT** | 114 sourates, 6236 ayahs, UTF-8, SHA-256 consigné |
| Texte Warsh | KFGQPC v30 | **FAIT** | 114 sourates, 6214 versets, JSON canonique, complétude vérifiée, UTF-8, hash consigné |
| Traduction Wolof | `wolof/quran_wolof.json` | **FAIT** | UTF-8, 6235 versets ; seul 20:46 manque ; 0 en trop |
| Traduction FR | Hamidullah (Tanzil) | **FAIT** | `data/translations/fr.hamidullah.txt`, 6249 lignes, SHA-256 `9834CFCD…7F03` |
| Traduction EN | Pickthall (Tanzil) | **FAIT** | `data/translations/en.pickthall.txt`, 6249 lignes, SHA-256 `4AABBF…3CC7` |
| Translittération | Tanzil `en.transliteration` | **FAIT** | `data/translations/en.transliteration.txt`, 6249 lignes, SHA-256 `8C20D9…E01D` |
| Audio Hafs | Islamic Network CDN | **PARTIEL** | endpoints 200 (début/fin) ; écoute manuelle et catalogue à finaliser |

---

## 2. Texte Hafs (Tanzil Uthmani v1.1) — FAIT

- Fichier canonique : `data/hafs/tanzil-uthmani.xml` (1 516 178 octets).
- **SHA-256** : `203F0F1BF3158B1E5BE4AB9F8F6870E570AAB6D9A626FE6192A70B75D4AFE0FD`.
- Vérifications :
  - en-tête : `Tanzil Quran Text (Uthmani, Version 1.1)` ;
  - 114 sourates ;
  - **6236 ayahs** au total ;
  - index `aya` **contigus 1..N** pour chaque sourate (aucun trou) ;
  - UTF-8 valide ;
  - bloc de copyright Tanzil présent dans le fichier.
- Règle : **ne pas modifier** le texte ; conserver le bloc de licence.

## 3. Texte Warsh (KFGQPC v30) — FAIT (décompte 6214 retenu/figé)

- Source fournie par l'utilisateur (7 fichiers du même jeu) ; après vérification de complétude, **seul le JSON est conservé** : `data/warsh/kfgqpc_warsh_v30.json` (2 866 147 octets).
- **SHA-256 (JSON)** : `1AFD0C853E29DDFA0111731F45D46792D42D850F571B10931C31EEEC9EBD8CE3`.
- Champs : `id, jozz, page, sura_no, sura_name_en, sura_name_ar, line_start, line_end, aya_no, aya_text_unicode`.
- Vérifications :
  - 114 sourates ; premier 1:1, dernier 114:6 ;
  - **6214 entrées** ; `id` contigus 1..6214, **sans doublon** ;
  - `aya_no` **contigus 1..N par sourate** (aucun trou) ; aucun doublon `(sourate, ayah)` ;
  - **aucun texte vide**, aucun caractère de contrôle/U+FFFD ; textes dans la plage arabe U+0600–U+06FF ;
  - pages 1..604 ; juz 1..30 ;
  - UTF-8 valide.
- **Complétude vérifiée** : le JSON est identique **à l'octet près** aux exports d'origine CSV, TXT, XML et HTML (hash canonique commun `ca73acc4…` sur les 6214 lignes, tous champs) ; le SQL contenait 6214 `INSERT` avec id 1..6214 dans l'ordre. Les 6 exports redondants (`xml, csv, txt, sql, html, xlsx`) ont été **supprimés le 2026-11-11** ; leurs hash sont conservés dans `data/README.md`.
- **Point majeur** : **6214 versets ≠ 6236 Hafs**. Les divisions de versets diffèrent selon la riwāya. **Ne jamais aligner Warsh sur la numérotation Hafs** ni combler avec du texte Hafs. Clé obligatoire : `(riwaya, sourate, ayah)`.
- **Décision (2026-11-12)** : décompte **6214 retenu/figé** (décompte médinois, Mushaf marocain). Cohérence interne établie.

## 4. Traduction Wolof — FAIT (avec un manque connu)

- Fichier : `wolof/quran_wolof.json` (1 855 670 octets) ; UTF-8 sans BOM.
- **SHA-256** : `23051E83A4CDCEF95BCFEDD90408AEA6D8E9B369C7D99D09EDF73F3040DDD90B`.
- Alignement **par coordonnées `(sourate, ayah)`** contre Tanzil v1.1 :
  - 114 sourates présentes ;
  - **6235** versets (référence : 6236) ;
  - **manquant : 20:46 uniquement** ;
  - **aucun verset en trop**.
- Riwāya : **non spécifiée** dans la source → ne jamais attribuer Hafs/Warsh.
- **Decision (2026-11-12)** : rendu 20:46 = afficher « traduction indisponible » (pas d'invention, pas de decalage).
- Le fichier contient un bloc `metadata` (attribution + audit) à conserver tel quel.

## 5. Audio Hafs (Islamic Network CDN) — PARTIEL

Contrôles réseau effectués (HEAD) :

| URL testée | Résultat |
|---|---|
| `/audio/128/ar.alafasy/1.mp3` | 200, `audio/mpeg`, 146 830 o |
| `/audio/128/ar.alafasy/6236.mp3` | 200, `audio/mpeg`, 132 620 o |
| `/audio/128/ar.husary/1.mp3` | 200, `audio/mpeg`, 82 558 o |
| `/audio/128/ar.husary/6236.mp3` | 200, `audio/mpeg`, 140 061 o |
| `/audio/128/ar.mahermuaiqly/1.mp3` | 200, `audio/mpeg`, 30 913 o |
| `/audio/128/ar.mahermuaiqly/6236.mp3` | 200, `audio/mpeg`, 33 419 o |
| `/audio/64/ar.husary/1.mp3` | 200, `audio/mpeg`, 42 417 o |
| `/audio/64/ar.mahermuaiqly/1.mp3` | 200, `audio/mpeg`, 30 934 o |
| `/audio-surah/128/ar.alafasy/1.mp3` | 200, `audio/mpeg`, 1 420 155 o |

Constats :
- les 3 récitateurs répondent en 128 kbps **et** 64 kbps (Husary/Al-Muaiqly en 64 vérifiés) ;
- les numéros extrêmes `1` et `6236` existent → indexation globale 1..6236 cohérente ;
- type `audio/mpeg` confirmé.

Reste à faire (PARTIEL) :
- [ ] vérifier la **complétude** (échantillonner plusieurs sourates, pas seulement les bornes) ;
- [ ] écoute manuelle d'un échantillon ≥ 10 versets (début/milieu/fin) par récitateur ;
- [x] **Decision (2026-11-12)** : 128 kbps par defaut, repli 64 kbps. ;
- [ ] récitateur (128 préféré, 64 en repli) ;
- [ ] consigner récitateur + licence + attribution dans l'écran Licences.

## 6. Traductions FR/EN et translittération — FAIT (2026-11-12)

- Fichiers : `data/translations/fr.hamidullah.txt` (948 096 o, SHA-256 `9834CFCD14B506A6C0223D86AC259E896F2BFB44C0823D83D827C27FFEA57F03`), `data/translations/en.pickthall.txt` (864 918 o, `4AABBFA9D96796F5A6B0217D2C39DCE1A3084F772BF6F2650E37082A774E3CC7`), `data/translations/en.transliteration.txt` (1 044 894 o, `8C20D95E484534E921CD2E0D2546AAB7F5300090C0BD76697095B3CA1DB1E01D`).
- Source : Tanzil (`fr.hamidullah`, `en.pickthall`, `en.transliteration`) ; logs `data/translations/meta/`.
- Controles : 6249 lignes chacun, 114 entrees `sura|1|`, format `sourate|ayah|texte`, UTF-8, alignement `(sourate, ayah)` (numerotation Hafs/Tanzil).
- Conditions : usage non commercial, attribution/source conservee, texte non modifie.

---

## 7. Points tranchés / restants

1. **Résolu (2026-11-12)** : wolof 20:46 → afficher « traduction indisponible ».
2. **Résolu (2026-11-11)** : Warsh — `JSON` seul conservé ; exports redondants supprimés, hash archivés.
3. **Résolu (2026-11-12)** : Warsh **6214 retenu/figé** (décompte médinois, Mushaf marocain).
4. **Résolu (2026-11-12)** : bitrate audio Hafs **128 kbps par défaut, repli 64 kbps**.
5. **Résolu (2026-11-12)** : **versionner texte/JSON** dans `data/`, **exclure l’audio** (téléchargement à la demande).

---

## 8. Règles respectées

- Aucune génération/correction de texte de mémoire.
- Aucun mélange Hafs/Warsh.
- **Numérotation propre à chaque riwāya** (Hafs 6236 ; Warsh 6214) ; clé `(riwaya, sourate, ayah)`.
- Provenance, version, licence et SHA-256 consignés.
- Les fichiers sources n'ont pas été modifiés.
