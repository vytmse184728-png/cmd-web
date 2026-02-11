#!/bin/sh
set -eu

DB_PATH="/srv/app/app/storage/history.sqlite"
mkdir -p /srv/app/app/storage

if [ ! -f "$DB_PATH" ]; then
  echo "[init] creating sqlite history db..."
  php /srv/app/app/lib/init_db.php
fi

echo "[start] php built-in server on :8081"
exec php -S 0.0.0.0:8081 -t /srv/app/app/public
