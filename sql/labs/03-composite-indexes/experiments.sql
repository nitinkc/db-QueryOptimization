\set ON_ERROR_STOP on
\pset pager off
SET search_path = commerce, public;
SELECT customer_id FROM orders GROUP BY customer_id ORDER BY count(*) DESC LIMIT 1 \gset

EXPLAIN (ANALYZE, BUFFERS, VERBOSE)
SELECT order_id, total_amount, created_at FROM orders
WHERE customer_id = :customer_id AND status = 'completed'
ORDER BY created_at DESC LIMIT 50;

SELECT indexname, indexdef FROM pg_indexes
WHERE schemaname = 'commerce' AND tablename = 'orders'
ORDER BY indexname;
