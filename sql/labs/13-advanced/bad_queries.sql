SET search_path = commerce, public;
EXPLAIN (ANALYZE, BUFFERS, SETTINGS)
SELECT product_id, count(*), sum(quantity * unit_price)
FROM order_items GROUP BY product_id;
