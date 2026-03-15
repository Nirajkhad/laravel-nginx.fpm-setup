#!/bin/bash

# Enable strict error handling
set -euo pipefail

# Install dependencies
composer install -vvv --prefer-dist --no-interaction --optimize-autoloader --ignore-platform-reqs

# Create storage symlink if it doesn't exist
if [ ! -L "/var/www/html/public/storage" ]; then
  php artisan storage:link
fi

# Generate APP_KEY if not set
APP_ENV_FILE="/var/www/html/.env"
if ! grep -q "^APP_KEY=base64:" ${APP_ENV_FILE} 2>/dev/null; then
  php artisan key:generate --force
fi

# Run migrations
php artisan migrate

# Clear caches
php artisan optimize:clear


exec php-fpm
