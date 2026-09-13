\set ON_ERROR_STOP on
\pset pager off
SET search_path = commerce, public;
EXPLAIN (ANALYZE, BUFFERS, VERBOSE)
SELECT customer_id, date_trunc('day', occurred_at) AS activity_day, count(*)
FROM customer_activity
WHERE occurred_at >= now() - interval '30 days'
GROUP BY customer_id, date_trunc('day', occurred_at)
ORDER BY activity_day DESC;
