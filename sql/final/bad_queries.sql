\set ON_ERROR_STOP on
\pset pager off
SET search_path = commerce, public;

EXPLAIN (ANALYZE, BUFFERS, VERBOSE, SETTINGS)
SELECT order_id, customer_id, total_amount, created_at
FROM final_orders
WHERE customer_id = 1 AND status = 'completed'
ORDER BY created_at DESC LIMIT 50;

EXPLAIN (ANALYZE, BUFFERS, VERBOSE, SETTINGS)
SELECT status, count(*), sum(total_amount)
FROM final_orders GROUP BY status ORDER BY sum(total_amount) DESC;

SELECT relname, n_live_tup, n_dead_tup, last_analyze
FROM pg_stat_user_tables WHERE relname IN ('orders', 'final_orders');
SELECT pid, wait_event_type, wait_event, pg_blocking_pids(pid), query
FROM pg_stat_activity WHERE state <> 'idle';
