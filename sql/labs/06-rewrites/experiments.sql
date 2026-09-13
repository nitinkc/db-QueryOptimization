\set ON_ERROR_STOP on
\pset pager off
SET search_path = commerce, public;

EXPLAIN (ANALYZE, BUFFERS, VERBOSE)
SELECT c.customer_id, c.email
FROM customers c
WHERE (SELECT count(*) FROM orders o WHERE o.customer_id = c.customer_id AND o.status = 'completed') > 0;

EXPLAIN (ANALYZE, BUFFERS, VERBOSE)
SELECT c.customer_id, c.email
FROM customers c
WHERE EXISTS (SELECT 1 FROM orders o WHERE o.customer_id = c.customer_id AND o.status = 'completed');

SELECT count(*) FROM (
  SELECT c.customer_id FROM customers c
  WHERE EXISTS (SELECT 1 FROM orders o WHERE o.customer_id = c.customer_id AND o.status = 'completed')
) q;
