\pset pager off
SELECT relname AS table_name, n_live_tup::bigint AS estimated_rows,
       pg_size_pretty(pg_total_relation_size(relid)) AS total_size
FROM pg_stat_user_tables
WHERE schemaname = 'commerce'
ORDER BY pg_total_relation_size(relid) DESC;

SELECT status, count(*) FROM commerce.orders GROUP BY status ORDER BY count(*) DESC;
SELECT customer_id, count(*) AS orders FROM commerce.orders GROUP BY customer_id ORDER BY orders DESC LIMIT 10;
SELECT product_id, count(*) AS items FROM commerce.order_items GROUP BY product_id ORDER BY items DESC LIMIT 10;
