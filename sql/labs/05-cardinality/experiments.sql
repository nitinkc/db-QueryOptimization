\set ON_ERROR_STOP on
\pset pager off
SET search_path = commerce, public;

EXPLAIN (ANALYZE, BUFFERS, VERBOSE)
SELECT * FROM orders
WHERE customer_id <= 10 AND status = 'completed'
ORDER BY created_at DESC;

SELECT attname, n_distinct, most_common_vals, most_common_freqs
FROM pg_stats
WHERE schemaname = 'commerce' AND tablename = 'orders'
AND attname IN ('customer_id', 'status');

SELECT customer_id, status, count(*)
FROM orders WHERE customer_id <= 10
GROUP BY customer_id, status ORDER BY customer_id, count(*) DESC;
