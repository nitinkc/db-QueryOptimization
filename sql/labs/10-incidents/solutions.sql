\set ON_ERROR_STOP on
\pset pager off
SET search_path = commerce, public;
\echo Rank by user impact, then separate cumulative workload, active execution, I/O, maintenance state, skew, and waits.
\echo High total time may mean many cheap calls; high mean time may affect few calls; waiting sessions are not executing slowly.
\echo A low-selectivity completed-status predicate can rationally use a sequential scan despite an index.
EXPLAIN (ANALYZE, BUFFERS, VERBOSE)
SELECT order_id, created_at FROM orders
WHERE status = 'completed' ORDER BY created_at DESC LIMIT 50;
\echo The index supports the selective ordered API shape, not every status query. Preserve snapshots before resetting statistics.
