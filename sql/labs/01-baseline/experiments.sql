\set ON_ERROR_STOP on
\pset pager off
SET search_path = commerce, public;
SELECT customer_id FROM orders GROUP BY customer_id ORDER BY count(*) DESC LIMIT 1 \gset

EXPLAIN (ANALYZE, BUFFERS)
SELECT order_id, status, total_amount, created_at
FROM orders
WHERE customer_id = :customer_id AND status = 'completed'
ORDER BY created_at DESC LIMIT 50;

SELECT pg_stat_reset_shared('io');
DISCARD PLANS;
CHECKPOINT;

EXPLAIN (ANALYZE, BUFFERS)
SELECT order_id, status, total_amount, created_at
FROM orders
WHERE customer_id = :customer_id AND status = 'completed'
ORDER BY created_at DESC LIMIT 50;
