SET search_path = commerce, public;
EXPLAIN (ANALYZE, BUFFERS)
SELECT c.customer_id, c.email
FROM customers c
WHERE (SELECT count(*) FROM orders o WHERE o.customer_id = c.customer_id AND o.status = 'completed') > 0;
