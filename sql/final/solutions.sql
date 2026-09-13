\set ON_ERROR_STOP on
\pset pager off
SET search_path = commerce, public;
\echo The prepared incident inserts a recent completed-order hotspot after ANALYZE, leaving stale statistics and an index that cannot support customer filtering or ordering.
\echo Lock waits, cumulative workload, and the aggregate query are competing signals; diagnose each before attributing API latency.
EXPLAIN (ANALYZE, BUFFERS, VERBOSE, SETTINGS)
SELECT order_id, customer_id, total_amount, created_at
FROM final_orders
WHERE customer_id = 1 AND status = 'completed'
ORDER BY created_at DESC LIMIT 50;
\echo Validate result equivalence, estimates, sort removal, buffers, repeated latency, write cost, rollback, and regression coverage.
