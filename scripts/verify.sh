#!/usr/bin/env bash
set -euo pipefail
for lab_dir in sql/labs/*; do
  for file in bad_queries.sql experiments.sql indexes.sql solutions.sql; do
    test -f "$lab_dir/$file" || { echo "Missing $lab_dir/$file" >&2; exit 1; }
  done
done
for file in prepare.sql bad_queries.sql experiments.sql indexes.sql solutions.sql workload.sql; do
  test -f "sql/final/$file" || { echo "Missing sql/final/$file" >&2; exit 1; }
done
docker compose config --quiet
docker compose exec -T postgres psql -v ON_ERROR_STOP=1 -U "${POSTGRES_USER:-lab}" -d "${POSTGRES_DB:-commerce_lab}" <<'SQL'
SELECT count(*) > 0 AS has_customers FROM commerce.customers;
SELECT count(*) > 0 AS has_orders FROM commerce.orders;
SELECT count(*) > 0 AS has_items FROM commerce.order_items;
SELECT extname FROM pg_extension WHERE extname = 'pg_stat_statements';
SQL
