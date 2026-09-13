\set ON_ERROR_STOP on
\pset pager off
SET search_path = commerce, public;
\echo Dead tuples are expected under MVCC; ratios, growth, workload, autovacuum history, and measured impact determine urgency.
\echo VACUUM makes space reusable and updates visibility information; ANALYZE refreshes planner statistics; neither proves physical bloat alone.
EXPLAIN (ANALYZE, BUFFERS, VERBOSE)
SELECT * FROM lab12_maintenance_demo WHERE status = 'completed';
\echo VACUUM FULL requires an exclusive lock and rewrites the table; do not prescribe it from n_dead_tup alone.
