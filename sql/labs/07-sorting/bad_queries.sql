SET search_path = commerce, public;
SET work_mem = '2MB';
EXPLAIN (ANALYZE, BUFFERS)
SELECT customer_id, sum(total_amount) revenue
FROM orders GROUP BY customer_id ORDER BY revenue DESC;
