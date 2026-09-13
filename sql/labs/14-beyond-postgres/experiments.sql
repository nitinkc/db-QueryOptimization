\set ON_ERROR_STOP on
\pset pager off
SET search_path = commerce, public;

SELECT pg_size_pretty(pg_total_relation_size('customer_activity')) AS postgres_bytes;
EXPLAIN (ANALYZE, BUFFERS, VERBOSE)
SELECT customer_id, date_trunc('day', occurred_at) AS activity_day, count(*)
FROM customer_activity
WHERE occurred_at >= now() - interval '30 days'
GROUP BY customer_id, date_trunc('day', occurred_at)
ORDER BY activity_day DESC;

\echo BigQuery: estimate bytes scanned with date partitioning and customer clustering.
\echo MongoDB: compare an event document pipeline with a pre-aggregated daily collection.
\echo Cassandra: design a bounded partition keyed for customer-and-day reads; do not translate the aggregation mechanically.
