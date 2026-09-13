\set ON_ERROR_STOP on
\pset pager off
SET search_path = commerce, public;

EXPLAIN (ANALYZE, BUFFERS, VERBOSE)
SELECT product_id, sku, price FROM products
WHERE sku = 'SKU-000000100';

EXPLAIN (ANALYZE, BUFFERS, VERBOSE)
SELECT product_id, sku, price FROM products
WHERE lower(sku) = lower('SKU-000000100');

EXPLAIN (ANALYZE, BUFFERS)
SELECT product_id FROM products WHERE price BETWEEN 40 AND 60;
EXPLAIN (ANALYZE, BUFFERS)
SELECT product_id FROM products WHERE price IN (40, 50, 60);
EXPLAIN (ANALYZE, BUFFERS)
SELECT product_id FROM products WHERE price + 10 = 60;
EXPLAIN (ANALYZE, BUFFERS)
SELECT product_id FROM products WHERE sku <> 'SKU-000000100';
EXPLAIN (ANALYZE, BUFFERS)
SELECT product_id FROM products WHERE name LIKE '%Product 100%';

SELECT indexname, indexdef FROM pg_indexes
WHERE schemaname = 'commerce' AND tablename = 'products'
ORDER BY indexname;
