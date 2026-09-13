\set ON_ERROR_STOP on
\pset pager off
SET search_path = commerce, public;

SELECT min(occurred_at), max(occurred_at), count(*) FROM customer_activity;
EXPLAIN (ANALYZE, BUFFERS, VERBOSE)
SELECT count(*) FROM customer_activity
WHERE occurred_at >= now() - interval '1 day';

SELECT pg_size_pretty(pg_total_relation_size('customer_activity')) AS total_size,
       pg_size_pretty(pg_relation_size('customer_activity')) AS heap_size;
