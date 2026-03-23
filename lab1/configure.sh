#!/usr/bin/env bash

set -e
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

mv "$PGDATA/pg_wal" "$HOME/opw98"
ln -s "$HOME/opw98" "$PGDATA/pg_wal"
echo "=== pg_wal перемещён в $HOME/opw98, создан symlink ==="

pg_ctl -D "$PGDATA" start -w
echo "=== Сервер запущен ==="

HBA="$PGDATA/pg_hba.conf"

cat > "$HBA" << 'EOF'
# TYPE  DATABASE        USER            ADDRESS                 METHOD

# "local" is for Unix domain socket connections only
local   all             all                                     peer

# TCP/IP local connections:
host    all             all             127.0.0.1/32            md5
host    all             all             ::1/128                 md5
EOF
echo "=== pg_hba.conf обновлён ==="

psql -v ON_ERROR_STOP=1 -p 5432 -U "$USER" -d postgres -f "$SCRIPT_DIR/config.sql"
echo "=== config.sql применён ==="


pg_ctl -D "$PGDATA" restart -w
echo "=== Сервер перезапущен на порту 9914 ==="
