# Drupal Updater

Un script Bash simple et efficace pour mettre à jour les modules Drupal et le cœur (core) via Composer et Drush.

## Fonctionnalités

- 🚀 **Mode Maintenance** : Active automatiquement le mode maintenance avant la mise à jour et le désactive après.
- 📦 **Sauvegarde** : Effectue une sauvegarde rapide via `Drush Backup and Migrate` (nécessite le module Drupal `backup_migrate` installé).
- 📥 **Composer** : Gère l'installation des modules via `composer require`.
- ⚙️ **Drush Automation** :
    - Mise à jour de la base de données (`updb`)
    - Mise à jour des traductions (`locale:update`) (nécessite le module `locale` / Interface Translation actif)
    - Export de la configuration (`config:export`)
    - Exécution du Cron
    - Reconstruction du cache (`cr`)
- ⚠️ **Nettoyage** : Désactive le mode maintenance en cas d'erreur.

## Prérequis

- Drupal 8/9/10/11
- Composer (`composer.phar` doit être présent dans `public_html`)
- Drush installé et accessible via `vendor/bin/drush`
- Dossier `public_html` contenant l'installation Drupal.
- **Module `backup_migrate`** installé pour les sauvegardes.
- **Module `locale`** (Interface Translation) activé pour les mises à jour de traduction.

## Installation

Pour des raisons de sécurité, ce script doit être installé dans le dossier **parent** de `public_html` (au-dessus du dossier web public).

1.  Placez-vous dans le dossier racine de votre projet :

```bash
cd /chemin/vers/votre/projet
```

2.  Créez le fichier `drupal-update.sh` et rendez-le exécutable :

```bash
touch drupal-update.sh
chmod +x drupal-update.sh
```

3.  Copiez le contenu du script depuis GitHub (format **Raw**) et collez-le dans votre fichier :
    - Lien Raw : `https://raw.githubusercontent.com/sahraouilarbi/drupal_updater/main/drupal-update.sh`

## Utilisation

Lancez le script en passant les modules à mettre à jour en argument :

```bash
./drupal-update.sh "drupal/module1:^version" "drupal/module2:^version"
```

### Exemple pour mettre à jour le cœur Drupal :

```bash
./drupal-update.sh "drupal/core-recommended:^10" "drupal/core-composer-scaffold:^10" "drupal/core-project-message:^10"
```

## Licence

MIT
