# Senior SQL Query Optimization Tutor & Production Performance Lab

A production-shaped PostgreSQL e-commerce laboratory for learning performance diagnosis from evidence rather than recipes.

## Training contract

Every investigation uses:

**Observe → Hypothesize → Measure → Explain → Change → Measure again → Compare → Trade-off**

Do not open a lab's `solutions.sql` until you have written a diagnosis. A sequential scan is not automatically bad, an index is not automatically useful, and planner cost is not elapsed time.

## Requirements

- Docker Desktop with at least 4 GB available memory
- GNU Make (optional; direct Docker Compose commands are documented)
- Approximately 5 GB free disk for `small`; considerably more for larger profiles

## Quick start

```bash
cp .env.example .env
make setup PROFILE=test
make stats
make first-lab
# Continue only after stating a hypothesis:
make experiment LAB=01-baseline
```

Use `make lab LAB=02-indexes` to start another module. Use `PROFILE=small` for observable local experiments after validating the setup. `test` only verifies correctness.

| Profile | Customers | Products | Orders | Order items (approx.) | Activity | Intended use |
|:----|---:|---:|---:|---:|---:|---|
| test | 1K | 500 | 5K | 20K | 10K | Fast validation |
| small | 100K | 50K | 500K | 2M | 2M | Laptop labs |
| medium | 1M | 500K | 10M | 40M | Workstation / GCP |
| large | 2M | 750K | 30M | 120M | Final-scale behavior |

The generator deliberately creates hot customers, hot products, recent-data concentration, status skew, and uneven categories. Runtime and storage depend on hardware and PostgreSQL configuration.

## Environment

PostgreSQL 17 runs with `pg_stat_statements`, I/O timing, lock logging, conservative `work_mem`, and JIT disabled initially. This makes plans and resource use easier to interpret. pgAdmin is optional:

```bash
make ui
```

Connect with host `postgres`, port `5432`, database `commerce_lab`, user/password `lab` from pgAdmin, or use `make shell`.

## Reference alignment

The curriculum covers and PostgreSQL-adapts the index and SARGability concepts in [SQL/Query Optimization by Nitin K Chaurasia](https://nitinkc.github.io/sql/query-optimization/). See the [source coverage map](docs/concepts/query-optimization-source.md) for exact mappings and cross-engine terminology corrections.

## Mental model

```text
SQL → Parser → Rewriter → Planner/Optimizer → Plan → Executor → CPU/Memory/Storage
```

- Parser validates syntax and builds a parse tree.
- Rewriter applies rules and expands views.
- Planner estimates cardinalities and costs candidate paths.
- Executor runs the selected operators.
- Buffers, memory, storage, locks, and CPU determine observed behavior.

## Documentation

Run the browser documentation locally with Docker:

```bash
make docs
```

Open [http://localhost:8000](http://localhost:8000). The site links the setup guide, [project layout](docs/project-layout.md), Docker workflow, curriculum, operating guidance, lab introductions, final simulation, and GCP notes. Use `make docs-build` to validate and generate the static site. GNU Make is optional; the [local Docker guide](docs/local-docker.md#run-without-make) provides direct Docker Compose commands.

## First session

Read the [training contract](docs/training-contract.md) and [Lab 01 guide](docs/labs/01-baseline.md), then run:

```bash
make first-lab
```

Your first question is intentionally diagnostic: **which plan node performs the most work, and what evidence proves it?**

## Safety

`EXPLAIN ANALYZE` executes its statement. Do not copy lab commands to production without reviewing side effects. The reset target is a disposable lab database.

## Layout

- `sql/bootstrap`: schema, scale-aware seed, dataset report
- `sql/indexes`: intentionally imperfect baseline indexes
- `sql/labs`: progressive investigations
- `sql/final`: unspoiled capstone incident
- `docs`: curriculum, operating guidance, and GCP setup



```bash
make setup PROFILE=test
make stats
make verify
make first-lab
```

## Without Make

```bash
docker compose up -d postgres
./scripts/wait-for-postgres.sh
docker compose exec -T postgres psql -v ON_ERROR_STOP=1 -U lab -d commerce_lab < sql/bootstrap/schema.sql
./scripts/seed.sh test
docker compose exec -T postgres psql -v ON_ERROR_STOP=1 -U lab -d commerce_lab < sql/indexes/baseline.sql
./scripts/verify.sh
make stats
```
