\set ON_ERROR_STOP on
\pset pager off
SET search_path = commerce, public;
SELECT customer_id, count(*) AS order_count
FROM orders
GROUP BY customer_id
ORDER BY order_count DESC
LIMIT 1
\gset

\echo Investigating customer :customer_id with :order_count orders
EXPLAIN (ANALYZE, BUFFERS, VERBOSE, SETTINGS)
SELECT order_id, status, total_amount, created_at
FROM orders
WHERE customer_id = :customer_id
  AND status = 'completed'
ORDER BY created_at DESC
LIMIT 50;
