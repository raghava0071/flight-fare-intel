#!/bin/bash
# Usage:
#   ./run_sql.sh "SELECT * FROM airlines;"
#   ./run_sql.sh imports/queries/price_drop_5pct.sql

if [[ -f "$1" ]]; then
  # If it's a local file path (like imports/queries/price_drop_5pct.sql)
  docker exec -it ffi-postgres psql -U ffi -d ffi -f "/${1}"
else
  # Otherwise treat it as a SQL command
  docker exec -it ffi-postgres psql -U ffi -d ffi -c "$1"
fi
