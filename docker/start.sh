#!/bin/sh
set -e
export PORT="${PORT:-8080}"
envsubst '${PORT}' < /etc/nginx/nginx.conf.template > /etc/nginx/nginx.conf
mkdir -p storage/app/purify/HTML storage/framework/cache storage/framework/sessions storage/framework/views storage/logs bootstrap/cache
chown -R www:www storage bootstrap/cache
php-fpm -D
exec nginx -g 'daemon off;'
