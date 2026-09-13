\set ON_ERROR_STOP on
\pset pager off
SET search_path = commerce, public;
\echo Hot customers and status are not necessarily independent; compare estimates before and after multivariate statistics.
EXPLAIN (ANALYZE, BUFFERS, VERBOSE)
SELECT * FROM orders
WHERE customer_id <= 10 AND status = 'completed'
ORDER BY created_at DESC;
\echo Extended statistics improve evidence available to the planner; the composite index addresses access and ordering costs.
