#!/bin/bash

# Arrêt immédiat en cas d'erreur
set -e

# Vérifier si au moins un module est fourni
if [ $# -eq 0 ]; then
    echo "Usage: $0 'drupal/module1:^version' ['drupal/module2:^version' ...]"
    exit 1
fi

# 1. Se déplacer dans le dossier
cd public_html || { echo "Erreur : dossier public_html introuvable"; exit 1; }

# --- FONCTION DE NETTOYAGE (en cas d'erreur) ---
cleanup() {
    echo "⚠️ Une erreur est survenue. Sortie du mode maintenance..."
    vendor/bin/drush state:set system.maintenance_mode 0
}
trap cleanup ERR

# --- DÉTECTION TYPE DE MISE À JOUR ---
ARGS_STRING="$*"
IS_CORE_UPDATE=0
COMPOSER_OPTIONS=""

if [[ "$ARGS_STRING" == *"drupal/core"* ]]; then
    echo "ℹ️ Mise à jour du cœur Drupal détectée."
    echo "   👉 Option '--update-with-all-dependencies' activée."
    echo "   👉 Le fichier .htaccess sera patché après l'installation."
    COMPOSER_OPTIONS="--update-with-all-dependencies"
    IS_CORE_UPDATE=1
fi

echo "🚀 Passage en mode maintenance..."
vendor/bin/drush state:set system.maintenance_mode 1

echo "📦 Sauvegarde via Backup and Migrate..."
vendor/bin/drush backup_migrate:quick_backup

# Exécuter composer
echo "📥 Installation des mises à jour via Composer..."
php composer.phar require "$@" $COMPOSER_OPTIONS

# Enchaîner les commandes Drush
echo "🔄 Mise à jour de la base de données (updb)..."
vendor/bin/drush updb -y

echo "🏳️ Mise à jour des traductions..."
vendor/bin/drush locale:check
vendor/bin/drush locale:update

echo "⚙️ Export de la configuration..."
vendor/bin/drush config:export -y

echo "🕒 Exécution de cron..."
vendor/bin/drush cron

echo "🧹 Reconstruction du cache (cr)"
vendor/bin/drush cr

echo "🚀 Remise en ligne..."
vendor/bin/drush state:set system.maintenance_mode 0

echo "✅ Terminé avec succès"