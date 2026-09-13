\set ON_ERROR_STOP on
\pset pager off
SET search_path = commerce, public;
\echo The lower() expression prevents the plain unique SKU index from matching the predicate.
EXPLAIN (ANALYZE, BUFFERS, VERBOSE)
SELECT product_id, sku, price FROM products
WHERE lower(sku) = lower('SKU-000000100');
\echo Compare scan type, rows filtered, and buffers. The expression index adds write and storage cost.
