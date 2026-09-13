# SQL Performance Lab guidance

## Hard rules

- Preserve intentional bad queries and imperfect baseline indexes.
- Put answers only in `solutions.sql`, never in learner documentation or `bad_queries.sql`.
- Keep the shared production-shaped schema and scale-aware seed in `sql/bootstrap/`; labs must not recreate unrelated toy schemas.
- Every executable lab should provide `bad_queries.sql`, `experiments.sql`, `indexes.sql`, and `solutions.sql`. Lab-specific setup may be added when isolation is required.
- Require a learner hypothesis before exposing or applying a solution.
- Treat `EXPLAIN ANALYZE` as executable SQL and preserve production safety warnings.

## Working map

- `sql/bootstrap/`: shared schema, seed, and dataset report
- `sql/indexes/`: intentionally imperfect baseline indexes
- `sql/labs/`: progressive executable investigations
- `sql/final/`: capstone preparation, workload, evidence, and solutions
- `docs/labs/`: learner-facing lab sequence
- `scripts/`: setup and verification automation
- `compose.yaml`: PostgreSQL, pgAdmin, and MkDocs services

## Verification

- Run `make setup PROFILE=test`, `make verify`, and `make verify-labs` after SQL or environment changes.
- Run `make docs-build` after documentation or navigation changes.
- Use `PROFILE=small` for locally observable performance; `test` validates correctness only.

## On-demand guidance

Invoke the repository skill `.devin/skills/sql-performance-mentor/SKILL.md` for interactive tutoring, query-plan diagnosis, lab facilitation, or capstone grading. Keep detailed teaching behavior in that skill rather than expanding this always-loaded file.
