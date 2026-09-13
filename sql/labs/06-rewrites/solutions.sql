\set ON_ERROR_STOP on
\pset pager off
SET search_path = commerce, public;
\echo COUNT computes all matches while EXISTS communicates an existential requirement and may stop at the first match.
EXPLAIN (ANALYZE, BUFFERS, VERBOSE)
SELECT c.customer_id, c.email
FROM customers c
WHERE EXISTS (SELECT 1 FROM orders o WHERE o.customer_id = c.customer_id AND o.status = 'completed');
\echo Prove semantic equivalence, then compare subplan loops, rows, and buffers.
