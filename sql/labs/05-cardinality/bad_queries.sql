SET search_path = commerce, public;
EXPLAIN (ANALYZE, BUFFERS)
SELECT * FROM orders
WHERE customer_id <= 10 AND status = 'completed'
ORDER BY created_at DESC;
