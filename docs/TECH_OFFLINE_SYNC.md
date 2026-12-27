# TECH_OFFLINE_SYNC.md — Hors ligne, synchronisation, conflits

## Déjà validé
- **App** : Flutter (iOS, Android, Desktop)
- **Base locale** : SQLite (Drift/sqflite)
- **Corpus texte** : JSON embarqué par riwāya (Hafs, Warsh)
- **Audio** : fichiers locaux, téléchargement à la demande, passages sélectionnés uniquement, privé par défaut
- **Synchronisation** : export/import de sauvegarde chiffrée ou sync paire-à-paire légère, pas de serveur central au MVP
- **Multi-support** : même compte possible sur PC/smartphone/tablette, données en local par appareil
- **Authentification** : optionnelle au démarrage, si sync/export utilisé entre plusieurs appareils reste optionnelle
- **10 utilisateurs max**

## Arbitrages (2026-11-02)

### 1) Ressources téléchargeables
- **Audio** : Téléchargable à la demande (passages sélectionnés), privé par défaut.
- **Traduction FR/EN** : Téléchargeable à la demande.
- **Translittération** : Téléchargeable à la demande.
- **Texte arabe (Hafs/Warsh)** : Reste **embarqué** en JSON (source unique par riwāya). Ne pas proposer en téléchargement séparé.
- **L'utilisateur** peut choisir de télécharger ou non traduction/translittération selon ses besoins/hors ligne.

### 2) Conflits entre appareils
- **Règle** : **Dernier écrit gagne** (last-write-wins). 
- **Horodatage** : Chaque écriture (état de passage, évaluation, lien responsable-élève, paramètres) doit porter un horodatage UTC.
- **Traçabilité** : En cas de conflit résolu par last-write-wins, conserver une trace minimale dans l'historique (type d'entité, horodatage ancien/nouveau) si pertinent, sans complexifier à l'excès pour le MVP.
- **Évaluations** : L'interdiction de modification après envoi reste en vigueur (pas de conflit "modification" autorisée).

### 3) Sauvegarde / export-import
- **Format** : JSON lisible par humain, structuré par entités (comptes, passages, états, évaluations, historique, liens, paramètres). 
- **Emballage** : Fichier unique `.json` compressé en `.zip` ou directement `.json` chiffré. Préférer **chiffrement symétrique simple** (ex. AES-GCM avec mot de passe dérivé) pour rester facile à utiliser sur tous types d'appareils.
- **Restauration** : Complète uniquement au MVP (restaurer l'intégralité du contenu du fichier sur l'appareil cible). Restauration partielle reportée.
- **Portabilité** : Le fichier doit pouvoir être copié/partagé manuellement (USB, AirDrop, partage fichier) sans serveur.
- **Traçabilité** : Conserver une métadonnée dans le fichier (date d'export, version de schéma, appareil d'origine) sans données sensibles inutiles.

### 4) Téléchargements incomplets
- **Statut** : **À ARBITRER** (proposition à affiner lors de la conception technique). 
- **Idée préliminaire** : Gérer un état "en cours", permettre une reprise si possible, nettoyer les fichiers partiers après échec/arrêt. À préciser plus tard.

### 5) Espace de stockage
- **Avertissement** : Afficher un avertissement avant tout téléchargement (audio, traduction, translittération). Indiquer la taille approximative si disponible.
- **Gestion** : Possibilité de supprimer manuellement les téléchargements (audio/traduction/translittération) dans les paramètres ou depuis la bibliothèque.
- **Pas de limite stricte** imposée par l'application au MVP, mais avertissement obligatoire.

### 6) Authentification
- **Statut** : **Optionnelle**. Usage solo autorisé sans compte. Si export/import ou sync paire-à-paire utilisé, pas obligatoirement liée à un compte serveur. Authentification locale (code PIN/appareil) ou simple reste optionnelle.

## Règles maintenues
- Hors ligne d'abord
- Audio privé, pas d'enregistrement arrière-plan
- Pas de modification après envoi
- Anonymat choix explicite, défaut nominatif
- Hafs/Warsh au choix, jamais mélangés
- Texte arabe embarqué, traductions/translittérations/audio à la demande

## Historique
- 2026-11-02 : Création selon arbitrages Priorité 4 (traduction/translittération téléchargeables, last-write-wins, format JSON chiffré simple à décider par conception, avertissement avant téléchargement, auth optionnelle).
