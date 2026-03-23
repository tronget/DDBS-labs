#!/usr/bin/env bash

set -e
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
PORT=9914

mkdir -p "$HOME/drj25"
mkdir -p "$HOME/eud79"

psql -v ON_ERROR_STOP=1 -p 9914 -U "$USER" -d postgres -f "$SCRIPT_DIR/stage3_admin.sql"
echo "=== stage3_admin.sql выполнен ==="

PGPASSWORD='dbuser_pass' psql -v ON_ERROR_STOP=1 -p 9914 -h 127.0.0.1 -U dbuser -d darkbluemath -f "$SCRIPT_DIR/stage3_user.sql"
echo "=== stage3_user.sql выполнен ==="

psql -v ON_ERROR_STOP=1 -p 9914 -U "$USER" -d darkbluemath -f "$SCRIPT_DIR/stage3_list.sql"
echo "=== stage3_list.sql выполнен ==="
