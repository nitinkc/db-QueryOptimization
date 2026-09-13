SET search_path = commerce, public;
EXPLAIN (ANALYZE, BUFFERS)
SELECT order_id, total_amount, created_at FROM orders
WHERE customer_id = 1 AND status = 'completed'
ORDER BY created_at DESC LIMIT 50;
