#!/bin/bash

# Enable strict error handling
set -euo pipefail

# Install dependencies
composer install --no-interaction --no-progress --optimize-autoloader --prefer-dist

# Create storage symlink if it doesn't exist
if [ ! -L "/var/www/html/public/storage" ]; then
  php artisan storage:link
fi

# Generate APP_KEY if not set
APP_ENV_FILE="/var/www/html/.env"
if ! grep -q "^APP_KEY=base64:" ${APP_ENV_FILE} 2>/dev/null; then
  php artisan key:generate --force
fi

# Clear caches
php artisan optimize:clear

# Run migrations
php artisan migrate

exec php-fpm
