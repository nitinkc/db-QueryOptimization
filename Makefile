SHELL := /bin/bash
DB ?= commerce_lab
DB_USER ?= lab
PROFILE ?= small
LAB ?= 01-baseline
PSQL = docker compose exec -T postgres psql -v ON_ERROR_STOP=1 -U $(DB_USER) -d $(DB)

.PHONY: up down ui docs docs-build reset schema seed indexes setup shell stats first-lab lab experiment candidate-indexes solution final-prepare final-lab verify verify-labs

up:
	docker compose up -d postgres

ui:
	docker compose --profile ui up -d

docs:
	docker compose --profile docs up -d docs

docs-build:
	docker compose --profile docs run --rm docs build --strict

down:
	docker compose down

reset:
	@echo "This deletes the lab database volume. Run: docker compose down -v"

schema:
	$(PSQL) < sql/bootstrap/schema.sql

seed:
	./scripts/seed.sh $(PROFILE)

indexes:
	$(PSQL) < sql/indexes/baseline.sql

setup: up
	./scripts/wait-for-postgres.sh
	$(MAKE) schema
	$(MAKE) seed PROFILE=$(PROFILE)
	$(MAKE) indexes

shell:
	docker compose exec postgres psql -U $(DB_USER) -d $(DB)

stats:
	$(PSQL) < sql/bootstrap/dataset_report.sql

first-lab:
	$(PSQL) < sql/labs/01-baseline/bad_queries.sql

lab:
	$(PSQL) < sql/labs/$(LAB)/bad_queries.sql

experiment:
	$(PSQL) < sql/labs/$(LAB)/experiments.sql

candidate-indexes:
	$(PSQL) < sql/labs/$(LAB)/indexes.sql

solution:
	$(PSQL) < sql/labs/$(LAB)/solutions.sql

final-prepare:
	$(PSQL) < sql/final/prepare.sql

final-lab:
	$(PSQL) < sql/final/bad_queries.sql

verify:
	./scripts/verify.sh

verify-labs:
	./scripts/verify-labs.sh
