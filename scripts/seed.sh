#!/usr/bin/env bash
set -euo pipefail
profile="${1:-small}"
case "$profile" in
  test)   customers=1000;    products=500;    orders=5000;     activities=10000 ;;
  small)  customers=100000;  products=50000;  orders=500000;   activities=2000000 ;;
  medium) customers=1000000; products=500000; orders=10000000; activities=50000000 ;;
  large)  customers=2000000; products=750000; orders=30000000; activities=200000000 ;;
  *) echo "Usage: $0 {test|small|medium|large}" >&2; exit 2 ;;
esac
printf 'Loading %s profile: customers=%s products=%s orders=%s activities=%s\n' "$profile" "$customers" "$products" "$orders" "$activities"
docker compose exec -T postgres psql -v ON_ERROR_STOP=1 -v customers="$customers" -v products="$products" -v orders="$orders" -v activities="$activities" -U "${POSTGRES_USER:-lab}" -d "${POSTGRES_DB:-commerce_lab}" < sql/bootstrap/seed.sql
