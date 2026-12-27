# CORPUS_INVENTAIRE.md — Hifz

> Statuts utilisés : **PROPOSITION** (piste retenue à valider), **À VÉRIFIER** (source citée mais licence/version non confirmée), **DIFFÉRÉ** (hors MVP), **VALIDÉ** (uniquement après accord explicite de l'utilisateur).
> Une source citée n'est jamais automatiquement approuvée.

> **Intégration (2026-11-02)** : voir `docs/INTEGRATION_CORPUS.md` (rapport détaillé) et `data/README.md` (provenance + SHA-256). Hafs Tanzil v1.1 vérifié (114 sourates / 6236 ayahs) ; wolof vérifié (6235 versets, seul 20:46 manque) ; audio CDN vérifié aux bornes ; **Warsh bloqué** (source non fournie).

## Règles générales (rappel des décisions)
- **Source unique de vérité par riwāya.** Hafs et Warsh séparés, jamais mélangés.
- **Texte arabe** : embarqué en JSON dans l'app.
- **Audio** : téléchargé à la demande, passages sélectionnés, privé par défaut.
- **Warsh** : texte en écriture OUI ; **aucun audio Warsh au MVP**.
- **Hafs audio** : minimum 1 récitant, maximum 3.
- **Licence** : critère "usage personnel uniquement" (app personal-first, max 10 utilisateurs).
- **Traçabilité** : provenance, version/date, riwāya, récitant, licence, format, contrôles, empreinte.
- **Traductions/translittération** : optionnelles, non affichées par défaut, téléchargeables.

---

## 1. Texte coranique

### 1.1 Hafs
| Champ | Valeur |
|---|---|
| Source | Tanzil Project — Tanzil Quran Text (Uthmani) |
| URL | https://tanzil.net/download |
| Riwaya | Hafs 'an 'Asim (Mushaf de Médine) |
| Version | 1.1 (publiée février 2021) |
| Format | Texte brut, TXT avec numéros d'ayah, XML, dump SQL (UTF-8) |
| Licence | Creative Commons Attribution 3.0 (CC BY 3.0) |
| Conditions | Copie/distribution verbatim autorisée ; **texte non modifiable** ; source (Tanzil) indiquée + lien vers tanzil.net ; mention de copyright incluse |
| Statut | **VALIDÉ + INTÉGRÉ (2026-11-02)** — `data/hafs/tanzil-uthmani.xml`, SHA-256 `203F0F1B…4AFE0FD` |
| Observations | Ne couvre QUE Hafs. Ne jamais l'utiliser pour Warsh. Plusieurs variantes de script (Simple, Uthmani, Minimal). Choisir **Uthmani** pour la cohérence. Gérer les marques de pause/sajdah/rub-el-hizb selon le rendu souhaité. |

**Contrôles Hafs**
- [x] Télécharger Uthmani v1.1, noter date et empreinte SHA-256.
- [x] Vérifier l'indexation sourate/ayah (114 sourates, 6236 ayahs, index contigus).
- [ ] Conserver le bloc de licence Tanzil dans l'app (écran « À propos / Licences »).
- [ ] Vérifier l'affichage des diacritiques avec la police choisie (ex. Amiri ou KFGQPC Hafs).

### 1.2 Warsh
| Champ | Valeur |
|---|---|
| Source | King Fahd Glorious Qur'an Printing Complex (KFGQPC) / Mushaf de Médine — narration Warsh |
| URL | https://qurancomplex.gov.sa/en/warsh · https://nashr.qurancomplex.gov.sa/en |
| Riwaya | Warsh 'an Nafi' |
| Jeu fourni | **`kfgqpc_warsh_v30`** — fourni par l'utilisateur (7 fichiers d'origine) ; **JSON seul conservé** dans `data/warsh/` |
| Format canonique | JSON UTF-8, tableau de 6214 objets (`id, jozz, page, sura_no, sura_name_en, sura_name_ar, line_start, line_end, aya_no, aya_text_unicode`) |
| Version | v30 |
| Taille / hash (JSON) | 2 866 147 octets ; SHA-256 `1AFD0C85…EBD8CE3` |
| Licence | Pas de blocage déclaré par l'utilisateur pour le **texte Warsh écrit** (2026-11-02). |
| Statut | **VALIDÉ + INTÉGRÉ (2026-11-02)** — `data/warsh/kfgqpc_warsh_v30.json`. L'**audio Warsh reste différé**. |
| Contrôles | 114 sourates ; **6214 entrées** ; id contigus sans doublon ; `aya_no` contigus par sourate ; 1:1 → 114:6 ; pages 1..604 ; juz 1..30 ; aucun texte vide/contrôle ; UTF-8 valide |
| Complétude | **Vérifiée** : JSON identique à l'octet près aux exports CSV/TXT/XML/HTML (hash canonique `ca73acc4…`) ; SQL 6214 `INSERT` id 1..6214. Exports redondants supprimés le 2026-11-11 (hash archivés dans `data/README.md`). |
| Observations | **6214 versets ≠ 6236 Hafs** (divisions différentes) → **ne jamais aligner Warsh sur Hafs**. Décompte officiel KFGQPC encore **À VÉRIFIER** en externe. |

**Risques Warsh**
- Pas de blocage de licence pour le texte écrit (décision utilisateur).
- **Ne jamais substituer du texte Hafs (Tanzil) pour couvrir Warsh.**
- Numérotation propre : clé `(riwaya, sourate, ayah)`.
- Confirmer le décompte officiel (6214) auprès de la source institutionnelle.

**Contrôles à faire avant intégration Warsh**
- [x] Licence texte écrit : validée par l'utilisateur (pas de blocage).
- [ ] Extraire puis vérifier intégralement (114 sourates, décompte des ayahs, diacritiques) par rapport au document source certifié.
- [ ] Conserver provenance, version de l'app/du document, empreinte.
- [ ] Audio Warsh : **différé** (aucun audio disponible, non prévu au MVP).

---

## 2. Traductions

| Langue | Source proposée | Détail / version | Licence | Statut |
|---|---|---|---|---|
| Français | **Hamidullah** (domaine public) via Tanzil | Collection Tanzil ; domaine public | Domaine public (à confirmer sur la fiche Tanzil) | **PROPOSITION** |
| Français (alternative) | QuranEnc (FR) | À identifier/versionner | API/termes QuranEnc : téléchargement et republication avec attribution, texte non modifiable | **À VÉRIFIER** |
| Anglais | **Pickthall** (domaine public) via Tanzil | Domaine public | Domaine public | **PROPOSITION** |
| Anglais (alternative) | QuranEnc — « Saheeh » (Noor International Center) v1.1.2 | `english_saheeh` | Termes QuranEnc : downloadable + redistributable avec attribution, non modifiable | **À VÉRIFIER** |
| Wolof | **JSON fourni par l'utilisateur** → `wolof/quran_wolof.json` | Traduction/interprétation, 114 sourates, 6235 versets, UTF-8 sans BOM ; voir §2.1 | Copyright « © Drouss - Weeru Koor 1441 h. / Mai 2020 » — droits confirmés par l'utilisateur | **VALIDÉ (2026-11-02)** |

**Notes traductions**
- Tanzil : « translations … non-commercial purposes only » ; lien de retour requis si >3 traductions utilisées. OK pour usage personnel.
- QuranEnc : termes favorables (download/republish avec attribution) mais vérifier langue FR et version exacte.
- Toujours attribuer le traducteur ; ne pas modifier le texte de la traduction.
- Les traductions servent de **garde-fou A** (B prioritaire). Ne jamais les présenter comme substitut du texte arabe.

**Contrôles traductions**
- [ ] Confirmer la licence exacte de chaque édition (FR et EN) et la version.
- [ ] Vérifier l'alignement ayah par ayah avec le texte arabe Hafs (même numérotation).
- [ ] Conserver le nom du traducteur + lien source dans l'écran Licences.

### 2.1 Wolof — `wolof/quran_wolof.json` (analysé 2026-11-02)

| Champ | Valeur |
|---|---|
| Fichier | `wolof/quran_wolof.json` — 1 855 670 octets / 1 814 648 caractères |
| Encodage | **UTF-8 valide, sans BOM** (vérifié en décodage strict ; le `é` en console n'était qu'un artefact d'affichage) |
| Structure | Objet `{ metadata, surahs[114] }` |
| `surahs[]` | `number`, `name_wolof`, `source_page`, `verses[]`, `declared_verse_count_source`, `extracted_verse_count`, `missing_verse_numbers_in_sequence` |
| `verses[]` | `number`, `text`, `source_page`, `printed_number`, `numbering_normalized` (bool) |
| Nombre total de versets | **6235** (au lieu de 6236 : 20:46 absent de la source, cf. audit) |
| Type | Traduction/**interprétation** en wolof (pas de texte arabe) |
| Langue / script | `wo` / Latin |
| Source | `Alxuraan.pdf`, 577 pages |
| Copyright | « © Drouss - Weeru Koor 1441 h. / Mai 2020 » |
| Traducteur (attribution) | Sëriñ Seexunaa Loo Ngaabu |
| Rédacteurs | Allaaji Mamadu Ngeer, Gëorgi Jaw |
| Révision | Sëriñ Muntaqaa Mbàkke |
| Riwāya | `qiraat: null` → **non spécifiée** ; ne jamais attribuer Hafs/Warsh à cette traduction |
| Statut | **VALIDÉ (2026-11-02)** — données propres et exploitables ; droits d'usage confirmés par l'utilisateur |

**Anomalies internes déclarées (bloc `audit`)**
- Sourate 20 : 134 versets extraits / 135 annoncés ; **verset 20:46 absent** (aucun texte inventé).
- Sourate 67 : 30 versets extraits / 12 annoncés dans l'en-tête source (numéros du corps conservés).
- Sourate 114 : 6 versets extraits / 4 annoncés dans l'en-tête source.
- Sourate 15 : premier numéro imprimé « 1/1 » normalisé en verset 1.
- Sourate 68 : numéro imprimé « 4. » après le 46 normalisé en 47.
- Basmala introductive omise quand imprimée séparément et non numérotée (sauf Fatiha, v.1).

**Conséquences pour l'intégration**
- **Alignement par clé `(sourate, ayah)`** avec le texte arabe, jamais par index linéaire (décalage global dû à 20:46).
- Prévoir l'absence de 20:46 côté wolof : afficher « traduction indisponible » plutôt que décaler.
- Vérifier l'usage des champs `printed_number` / `numbering_normalized` pour les sourates 15/67/68/114.
- Conserver le bloc `metadata` (attribution + audit) intégralement.
- **Ne pas** déduire de riwāya de cette traduction.

**Contrôles Wolof**
- [x] Structure et encodage vérifiés (UTF-8 strict, 114 sourates, 6235 versets).
- [x] Droits d'usage confirmés par l'utilisateur (2026-11-02).
- [ ] Décider du rendu pour 20:46 manquant et des numérotations 67/114.

---

## 3. Translittération

| Source | Détail | Licence | Statut |
|---|---|---|---|
| Tanzil — translittération latine (`ara-quran-la` / `en.transliteration`) | Romanisation liée au texte Hafs | Annoncée CC BY 3.0 ; à confirmer sur la fiche Tanzil | **VALIDÉ (source retenue — décision utilisateur 2026-11-02)** |
| Quranic Arabic Corpus (corpus.quran.com) | Translittération mot à mot + anglais | GNU GPL v3.0 | Non retenu |

**Notes translittération**
- La translittération est liée au texte/à la lecture : prévoir qu'elle ne couvre **que Hafs** au MVP (cohérent avec « pas d'audio Warsh »).
- Pour Warsh, la translittération demanderait une vérification dédiée : **différée**.
- Non affichée par défaut ; téléchargeable (décision UX).

**Contrôles translittération**
- [ ] Confirmer la licence (Tanzil CC BY 3.0 ?) et la version.
- [ ] Vérifier l'alignement mot/ayah et l'encodage des caractères spéciaux (ā, ī, ū, ḥ, ṣ…).
- [ ] Décider si l'on prend Tanzil (aligné Hafs) ou le Corpus (GPL, mot à mot).

---

## 4. Audio Hafs (MVP : 1 à 3 récitateurs)

### 4.1 Source principale proposée — Islamic Network CDN / AlQuranCloud
| Champ | Valeur |
|---|---|
| Source | Islamic Network — CDN `cdn.islamic.network` (projet AlQuranCloud) |
| URL | https://alquran.cloud/cdn · https://cdn.islamic.network |
| Formats | Par ayah : `.../quran/audio/{bitrate}/{edition}/{ayah}.mp3` ; par sourate : `.../quran/audio-surah/{bitrate}/{edition}/{surah}.mp3` |
| Bitrates | 192, 128, 64, 48, 40, 32 kbps (disponibilité variable par récitateur, voir `info.json`) |
| Licence | Termes Islamic Network : récitations sous licence **redistribution non commerciale gratuite** aux bitrates publiés ; streaming/embed/téléchargement pour usage **personnel et éducatif** autorisés ; copyright des récitateurs ; retrait possible à leur demande |
| Statut | **PROPOSITION (source audio Hafs principale)** |
| Observations | Licence plus claire et centralisée qu'EveryAyah. Pas de clé API, soft rate-limit. Mettre en cache/CDN autant que possible. Récitateurs disponibles (ex.) : Alafasy, Husary, Hudhaify, Maher Al Muaiqly, Muhammad Ayyoub, etc. |

### 4.2 Récitateurs Hafs candidats (max 3)
| # | Récitant | Édition CDN (ex.) | Style | Bitrate cible | Statut |
|---|---|---|---|---|---|
| 1 | Mahmoud Khalil Al-Husary | `ar.husary` | Murattal | 128 (ou 64) | **PROPOSITION** |
| 2 | Mishary Rashid Alafasy | `ar.alafasy` | Murattal | 128 | **PROPOSITION** |
| 3 | Maher Al Muaiqly | `ar.mahermuaiqly` | Murattal | 128 | **PROPOSITION** |

> Critère de sélection appliqué : disponibilité complète + licence claire (usage personnel/non commercial). À ajuster selon vérification `info.json` (bitrate réellement disponible, complétude 6236 fichiers).

### 4.3 Source alternative — EveryAyah (non retenue en principal)
| Champ | Valeur |
|---|---|
| URL | https://everyayah.com/data/ |
| Formats | MP3 par ayah `{SSS}{AAA}.mp3`, dossiers par récitateur/bitrate (32–192 kbps) |
| Licence | **Absence de licence globale** : pages license/terms en 404 ; mention « Recitation license: UNKNOWN » ; seul le lien de retour pour les *timings* est exigé |
| Statut | **À VÉRIFIER / non recommandé en principal** |
| Observations | Très pratique et populaire, mais redistribution/usage non clairement accordés. À n'utiliser qu'en dernier recours, avec attribution et en restant prudent. |

**Contrôles audio Hafs**
- [ ] Vérifier `info.json` de la CDN : récitateur + bitrate + complétude (6236 ayahs).
- [ ] Contrôle d'indexation sourate/ayah et nommage des fichiers.
- [ ] Écoute d'un échantillon **≥ 10 versets** (début/milieu/fin) par récitateur.
- [ ] Vérifier l'absence de coupures/fichiers tronqués ; consigner les anomalies.
- [ ] Conserver attribution (récitateur + Islamic Network) dans l'écran Licences.
- [ ] Prévoir le retrait à la demande d'un récitateur (copyright).

### 4.4 Audio Warsh
- **Aucun audio Warsh au MVP** (décision validée).
- Des enregistrements Warsh existent en périphérie (ex. dossiers `warsh_*` chez certaines sources), mais **licence non vérifiée** → **DIFFÉRÉ**.

---

## 5. Synthèse des statuts

| Élément | Source proposée | Statut | Point bloquant |
|---|---|---|---|
| Texte Hafs | Tanzil Uthmani v1.1 | PROPOSITION | Non bloquant (licence claire) |
| Texte Warsh | KFGQPC (Word/police) | VALIDÉ (texte écrit) | Audio Warsh différé |
| Traduction FR | Hamidullah (domaine public, Tanzil) | PROPOSITION | Confirmer domaine public |
| Traduction EN | Pickthall (domaine public, Tanzil) | PROPOSITION | Non bloquant |
| Traduction Wolof | `wolof/quran_wolof.json` (utilisateur) | VALIDÉ | 20:46 absent (rendu à décider) |
| Translittération | Tanzil | VALIDÉ | Confirmer licence CC BY 3.0 + couverture Hafs |
| Audio Hafs (1–3) | Islamic Network CDN | PROPOSITION | Non bloquant (usage perso/éducatif) |
| Audio Warsh | — | DIFFÉRÉ | Hors MVP |

---

## 6. Décisions d'ensemble
1. **Hafs texte** : Tanzil Uthmani v1.1 (CC BY 3.0). **VALIDÉ.**
2. **Hafs audio** : Islamic Network CDN (2–3 récitateurs murattal, 128/64 kbps). **VALIDÉ.**
3. **Traductions** : Hamidullah (FR, domaine public) + Pickthall (EN, domaine public) + **Wolof (`wolof/quran_wolof.json`, droits confirmés)**.
4. **Translittération** : Tanzil. **VALIDÉ.**
5. **Warsh texte** : KFGQPC — texte écrit inclus au MVP. **VALIDÉ (décision utilisateur).**
6. **Warsh audio** : **DIFFÉRÉ** (aucun audio disponible).

---

## 7. Historique
- 2026-11-02 : création initiale selon arbitrages (source unique par riwāya ; Warsh texte sans audio ; Hafs audio max 3, min 1 ; licence usage personnel ; texte JSON ; audio à la demande).
- 2026-11-02 : investigation menée. Hafs = Tanzil (CC BY 3.0) proposé ; Warsh = KFGQPC avec licence à vérifier ; audio Hafs = Islamic Network CDN proposé, EveryAyah écarté en principal (licence inconnue) ; traductions Hamidullah/Pickthall (domaine public) proposées ; translittération à vérifier.
- 2026-11-02 : décisions utilisateur — Hafs texte Tanzil + audio Islamic Network CDN validés ; **Warsh texte écrit validé, audio Warsh différé** (pas de souci de licence sur l'écrit) ; **translittération Tanzil validée** ; **traduction wolof** ajoutée (JSON utilisateur, détails/provenance à fournir).
- 2026-11-02 : analyse de `wolof/quran_wolof.json` — UTF-8 valide sans BOM ; 114 sourates, 6235 versets ; traduction/interprétation (Sëriñ Seexunaa Loo Ngaabu), © Drouss - Weeru Koor 1441/Mai 2020 ; riwāya non spécifiée ; anomalies 20:46, 67, 114 documentées ; alignement par `(sourate, ayah)` requis.
- 2026-11-02 : **droits d'usage du JSON wolof confirmés par l'utilisateur → statut VALIDÉ**.
