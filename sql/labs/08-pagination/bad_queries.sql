SET search_path = commerce, public;
EXPLAIN (ANALYZE, BUFFERS)
SELECT order_id, created_at FROM orders
ORDER BY order_id LIMIT 50 OFFSET 400000;
