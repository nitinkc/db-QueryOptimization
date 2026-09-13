#!/usr/bin/env bash
set -euo pipefail
until docker compose exec -T postgres pg_isready -U "${POSTGRES_USER:-lab}" -d "${POSTGRES_DB:-commerce_lab}" >/dev/null 2>&1; do sleep 1; done
