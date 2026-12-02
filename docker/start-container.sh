#!/bin/sh
set -eu

PORT_VALUE="${PORT:-8080}"
case "$PORT_VALUE" in
    ''|*[!0-9]*)
        echo "Invalid Railway PORT: $PORT_VALUE" >&2
        exit 1
        ;;
esac

sed "s/__PORT__/$PORT_VALUE/g" /etc/nginx/templates/default.conf.template > /etc/nginx/conf.d/default.conf

exec /usr/bin/supervisord -n -c /etc/supervisor/supervisord.conf
