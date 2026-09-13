# Production operations

Complete Labs 10–13 first.

<quiz>
A query leads `pg_stat_statements.total_exec_time` but has low mean latency. What might this indicate?
- [x] A cheap query called very frequently
- [ ] A blocking lock must exist
- [ ] Its plan has the highest per-call latency
- [ ] Statistics are transaction-local

Rank workload by user impact using calls, mean time, total time, rows, and the observation window.
</quiz>

<quiz>
A session has high elapsed request latency and `wait_event_type = 'Lock'`. What should you investigate first?
- [ ] Its sort method
- [x] The blocking chain and root transaction
- [ ] JIT compilation
- [ ] A covering index on every table

Waiting time is not execution time. Follow `pg_blocking_pids()` before tuning the blocked query.
</quiz>

<quiz>
Which actions are safe conclusions from a high `n_dead_tup` value alone?
- [ ] Run `VACUUM FULL` immediately
- [ ] Reindex every table
- [x] Gather table size, workload, vacuum history, growth, and measured impact
- [ ] Disable autovacuum

Dead tuples are normal under MVCC. The statistic alone does not prove physical bloat or justify an exclusive rewrite.
</quiz>

<quiz>
What is the primary difference between `ANALYZE` and `VACUUM`?
- [x] `ANALYZE` refreshes planner statistics; `VACUUM` reclaims dead-tuple space for reuse and maintains visibility
- [ ] `ANALYZE` creates indexes; `VACUUM` drops them
- [ ] `VACUUM` changes query results
- [ ] They are aliases

`VACUUM (ANALYZE)` performs both activities, but each addresses a distinct concern.
</quiz>

<quiz>
Why can forced JIT make a small analytical query slower?
- [ ] JIT disables aggregation
- [x] Compilation overhead can exceed execution savings
- [ ] JIT forces disk spills
- [ ] JIT changes transaction isolation

Compare planning, JIT generation, execution, and repeated workload behavior.
</quiz>

<quiz>
Which evidence is needed before increasing parallel workers?
- [x] Worker launch and per-worker activity
- [x] Single-query speedup
- [x] Throughput under concurrency
- [ ] Only whether a `Gather` node appears

Parallel execution consumes shared CPU and worker capacity. Optimize system throughput, not just one isolated query.
</quiz>

[Previous: Resources and scale](resources-and-scale.md) · [Next: Architecture and capstone](architecture-and-capstone.md)
