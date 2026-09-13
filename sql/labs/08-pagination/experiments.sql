\set ON_ERROR_STOP on
\pset pager off
SET search_path = commerce, public;
SELECT GREATEST(count(*) / 2 - 1, 0) AS lab_offset FROM orders \gset

EXPLAIN (ANALYZE, BUFFERS, VERBOSE)
SELECT order_id, created_at FROM orders
ORDER BY order_id LIMIT 50 OFFSET :lab_offset;

SELECT order_id AS cursor_id FROM orders
ORDER BY order_id OFFSET :lab_offset LIMIT 1 \gset

EXPLAIN (ANALYZE, BUFFERS, VERBOSE)
SELECT order_id, created_at FROM orders
WHERE order_id > :cursor_id ORDER BY order_id LIMIT 50;
