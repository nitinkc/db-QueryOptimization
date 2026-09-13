\set ON_ERROR_STOP on
\pset pager off
SET search_path = commerce, public;
SELECT customer_id FROM orders GROUP BY customer_id ORDER BY count(*) DESC LIMIT 1 \gset
\echo Equality columns lead; created_at supplies ordered traversal; INCLUDE can avoid heap access when visibility permits.
EXPLAIN (ANALYZE, BUFFERS, VERBOSE)
SELECT order_id, total_amount, created_at FROM orders
WHERE customer_id = :customer_id AND status = 'completed'
ORDER BY created_at DESC LIMIT 50;
\echo Compare explicit sorting, processed rows, heap fetches, and write/storage trade-offs.
