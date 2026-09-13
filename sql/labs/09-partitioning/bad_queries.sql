SET search_path = commerce, public;
EXPLAIN (ANALYZE, BUFFERS)
SELECT count(*) FROM customer_activity
WHERE occurred_at >= now() - interval '1 day';
