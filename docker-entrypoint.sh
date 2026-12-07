#!/bin/bash
set -e

# Ensure storage & cache permissions
chown -R www-data:www-data /var/www/html/storage /var/www/html/bootstrap/cache
chmod -R 775 /var/www/html/storage /var/www/html/bootstrap/cache

# Create storage symlink if not exists
php artisan storage:link --force 2>/dev/null || true

# Clear & cache config/routes/views if .env / APP_KEY is set
php artisan config:clear 2>/dev/null || true
php artisan route:clear 2>/dev/null || true
php artisan view:clear 2>/dev/null || true

exec apache2-foreground
