#!/usr/bin/env sh
set -eu
DB="$1"
sqlite3 -separator '|' "$DB" "SELECT node, cycles FROM battery ORDER BY node;" | while IFS='|' read -r node cyc; do
  case "$node" in \#*) continue ;; esac
  bars=$(printf '%*s' $((cyc / 10)) '' | tr ' ' '#')
  printf '%-12s %s (%d)\n' "$node" "$bars" "$cyc"
done