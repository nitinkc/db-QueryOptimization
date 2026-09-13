SET search_path = commerce, public;
EXPLAIN (ANALYZE, BUFFERS)
SELECT product_id, sku, price FROM products
WHERE lower(sku) = lower('SKU-000000100');
