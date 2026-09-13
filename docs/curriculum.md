# Progressive curriculum

| Level | Lab | Primary evidence |
|---:|---|---|
| 1 | [Baseline](labs/01-baseline.md) | Timing, rows, loops, buffers |
| 2 | [Index access paths](labs/02-indexes.md) | Selectivity and heap access |
| 3 | [Composite indexes](labs/03-composite-indexes.md) | Prefix, equality/range/order |
| 4 | [Join optimization](labs/04-joins.md) | Join algorithm and row multiplication |
| 5 | [Cardinality](labs/05-cardinality.md) | Estimates, skew, extended statistics |
| 6 | [Query rewrites](labs/06-rewrites.md) | Equivalent results, different work |
| 7 | [Sort and aggregate](labs/07-sorting.md) | Memory and temporary I/O |
| 8 | [Pagination](labs/08-pagination.md) | Rows discarded as offset grows |
| 9 | [Partitioning](labs/09-partitioning.md) | Pruning and maintenance trade-offs |
| 10 | [Incidents](labs/10-incidents.md) | Database and application signals |
| 11 | [Concurrency](labs/11-concurrency.md) | Execution versus lock wait |
| 12 | [Maintenance](labs/12-maintenance.md) | Dead tuples, vacuum, bloat, statistics |
| 13 | [Advanced](labs/13-advanced.md) | Parallelism, JIT, WAL, checkpoints, caching |
| 14 | [Other engines](labs/14-beyond-postgres.md) | Storage/execution model changes the answer |
| Final | [Incident simulation](labs/final-simulation.md) | End-to-end diagnosis and rollout judgment |

Every lab follows: Observe → Hypothesize → Measure → Explain → Change → Measure again → Compare → Trade-off.

Each module directory is intentionally split into `bad_queries.sql`, `experiments.sql`, `indexes.sql`, and `solutions.sql`. Follow the [training contract](training-contract.md): establish evidence first, run experiments after stating a hypothesis, and inspect solutions only after recording a diagnosis.

Start with [Lab 01 — Establish the Baseline](labs/01-baseline.md), use the [operations guide](operations.md) during every investigation, and finish with the [production simulation](labs/final-simulation.md).
