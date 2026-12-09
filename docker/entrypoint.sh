#!/bin/bash
set -e

git config --global --add safe.directory /var/www/html/laravel

export COMPOSER_PROCESS_TIMEOUT=2000


if [ "$IS_PRIMARY" = "true" ]; then
    composer install --no-interaction --optimize-autoloader
    npm ci && npm run build
    php artisan migrate:fresh --seed --force
fi


echo "Starting PHP-FPM..."
exec "$@"