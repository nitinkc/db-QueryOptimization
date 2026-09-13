\set ON_ERROR_STOP on
\pset pager off
SET search_path = commerce, public;

SET work_mem = '2MB';
EXPLAIN (ANALYZE, BUFFERS, VERBOSE, SETTINGS)
SELECT customer_id, sum(total_amount) revenue
FROM orders GROUP BY customer_id ORDER BY revenue DESC;

SET work_mem = '64MB';
EXPLAIN (ANALYZE, BUFFERS, VERBOSE, SETTINGS)
SELECT customer_id, sum(total_amount) revenue
FROM orders GROUP BY customer_id ORDER BY revenue DESC;
RESET work_mem;
