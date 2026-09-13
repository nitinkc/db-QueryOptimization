#!/usr/bin/env bash
set -euo pipefail
user="${POSTGRES_USER:-lab}"
database="${POSTGRES_DB:-commerce_lab}"
run_sql() {
  docker compose exec -T postgres psql -q -v ON_ERROR_STOP=1 -U "$user" -d "$database" < "$1" >/dev/null
}
for lab_dir in sql/labs/*; do
  run_sql "$lab_dir/bad_queries.sql"
  run_sql "$lab_dir/experiments.sql"
  run_sql "$lab_dir/indexes.sql"
  run_sql "$lab_dir/solutions.sql"
done
run_sql sql/final/prepare.sql
run_sql sql/final/bad_queries.sql
run_sql sql/final/experiments.sql
run_sql sql/final/indexes.sql
run_sql sql/final/solutions.sql
echo "All lab SQL executed successfully."
