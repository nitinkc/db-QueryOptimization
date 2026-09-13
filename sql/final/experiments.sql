\set ON_ERROR_STOP on
\pset pager off
SET search_path = commerce, public;

SELECT customer_id, status, count(*)
FROM final_orders GROUP BY customer_id, status ORDER BY count(*) DESC LIMIT 20;
SELECT indexname, indexdef FROM pg_indexes
WHERE schemaname = 'commerce' AND tablename = 'final_orders';
SELECT attname, n_distinct, most_common_vals, most_common_freqs
FROM pg_stats WHERE schemaname = 'commerce' AND tablename = 'final_orders';

EXPLAIN (ANALYZE, BUFFERS, VERBOSE)
SELECT order_id, customer_id, total_amount, created_at
FROM final_orders
WHERE customer_id = 1 AND status = 'completed'
ORDER BY created_at DESC LIMIT 50;

\echo Optional lock signal: in Session A run BEGIN; UPDATE commerce.final_lock_target SET value='held' WHERE id=1;
\echo In Session B run an UPDATE of the same row; use a third session to inspect pg_blocking_pids(), then roll both back.
