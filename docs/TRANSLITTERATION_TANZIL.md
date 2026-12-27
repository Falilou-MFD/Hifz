# Translittération Tanzil → Unicode — proposition

Statut : **PROPOSITION — À VÉRIFIER** (échantillon généré, généralisation en attente de validation).

## Source

- Fichier : `data/translations/en.transliteration.txt` (Tanzil, UTF-8, `sourate|ayah|texte`).
- 6 236 versets + 11 lignes de commentaires ; source **non modifiée**.
- Balises : `<u>` 43 682, `<b>` 10 920, `<i>` 853, `<strong>` 1.

## Règles de conversion appliquées

| Source | Conversion | Exemple |
|---|---|---|
| `<b>…</b>` | supprimé (lettres assimilées/finales non prononcées) | `a<b>l</b>rra…` → `arra…` |
| `<u>a</u>` / `<u>i</u>` / `<u>u</u>` | `ā` / `ī` / `ū` | `All<u>a</u>hi` → `Allāhi` |
| `<u>h</u>` / `<u>s</u>` / `<u>d</u>` / `<u>t</u>` / `<u>z</u>` / `<u>S</u>` | `ḥ` / `ṣ` / `ḍ` / `ṭ` / `ẓ` / `ṣ` | `Al<u>h</u>amdu` → `Alḥamdu` |
| `<u>th</u>` | `dh` (ذ) | `alla<u>th</u>eena` → `alladhīna` |
| `<i><u>th</u></i>` | `ẓ` (ظ) | `AAa<i><u>th</u></i>eem` → `ʿaẓīm` |
| `<u>thth</u>` | `dhdh` (ذّ) | `ka<u>thth</u>aboo` → `kadhdhabū` |
| `<i><u>thth</u></i>` | `ẓẓ` (ظّ) | `a<i><u>thth</u></i>…` → `aẓẓ…` |
| `<u>Tha</u>` | `Dhā` | `<u>Tha</u>lika` → `Dhālika` |
| `<u>ss</u>` / `<u>dd</u>` / `<u>tt</u>` | `ṣṣ` / `ḍḍ` / `ṭṭ` | `a<u>ss</u>al<u>a</u>ta` → `aṣṣalāta` |
| `<u>sh</u>` / `<u>dh</u>` / `<u>kh</u>` | conservés (`sh`, `dh`, `kh`) | — |
| `AA` | `ʿ` (ʿayn) | `alAA<u>a</u>lameen` → `alʿālamīn` |
| `ee` / `oo` | `ī` / `ū` | `yuminoona` → `yuminūna` |
| `aa` | **non converti** (ambigu : hamza + voyelle) | `waantum` reste `waantum` |
| `<i>`, `<strong>` | balises retirées | — |

Les caractères produits (`ā ī ū ḥ ṣ ḍ ṭ ẓ ʿ ʾ`) sont des codepoints Unicode précomposés (UTF-8, NFC de fait).

## Outil

- Script : `tool/convert_transliteration.dart` (Dart, sans dépendance).
- Échantillon : `dart run tool/convert_transliteration.dart`
  → `docs/echantillons/transliteration_tanzil_echantillon.md` (1:1–7, 2:1–20, 2:22, 2:28, 112:1–4).
- Génération complète (après validation) : `dart run tool/convert_transliteration.dart --all`
  → `app/assets/corpus/translations/en.transliteration.unicode.txt` (6 236 lignes, 0 balise).
- Rapport : 6 236 lignes converties, 11 commentaires, 0 invalide, 0 balise restante.

## Points à vérifier avant généralisation

1. **Hamza** : le schéma source ne distingue pas toujours `ʾ` ; ex. `sawāon` (2:6) au lieu de `sawāʾun`. Faut-il ajouter une règle ou conserver la forme source ?
2. **`aa`** : non converti volontairement (`waantum`, `aandhartahum`) pour ne pas créer de faux allongements. Faut-il traiter certains cas ?
3. **Assimilation** : `arraḥmāni` / `aṣṣirāṭa` sans trait d'union ; conserver ou ajouter `ar-raḥmāni` / `aṣ-ṣirāṭa` ?
4. **`<strong>A</strong>`** (2:28) : balise retirée → `biAllāhi`. Faut-il `bi-ʾAllāhi` ?
5. **Shadda** : non marquée dans le schéma source ; acceptable ?
6. **Validation** : l'échantillon ci-dessus est-il conforme à la convention attendue ?

Après validation : générer l'asset complet, l'ajouter au corpus, remplacer l'affichage brut dans `reading_screen.dart`, ajouter un test « aucune balise » et un test de quelques versets de référence.
