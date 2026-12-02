#!/bin/sh
set -e

# Настройка прав на записываемые директории Laravel, если проект уже инициализирован
for dir in /var/www/html/storage /var/www/html/bootstrap/cache; do
    if [ -d "$dir" ]; then
        chown -R www-data:www-data "$dir"
        chmod -R ug+rwX "$dir"
    fi
done

exec "$@"
