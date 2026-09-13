SET search_path = commerce, public;
EXPLAIN (ANALYZE, BUFFERS)
SELECT c.region, count(*)
FROM customers c
JOIN orders o ON o.customer_id = c.customer_id
JOIN order_items oi ON oi.order_id = o.order_id
JOIN payments p ON p.order_id = o.order_id
WHERE o.created_at >= now() - interval '30 days'
GROUP BY c.region;
