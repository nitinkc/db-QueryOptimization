\set ON_ERROR_STOP on
\pset pager off
SET search_path = commerce, public;
\echo Joining two one-to-many relations multiplies rows and changes count semantics if the requirement is orders by region.
EXPLAIN (ANALYZE, BUFFERS, VERBOSE)
SELECT c.region, count(*)
FROM customers c
JOIN orders o ON o.customer_id = c.customer_id
WHERE o.created_at >= now() - interval '30 days'
GROUP BY c.region;
\echo Remove joins that do not contribute to the requirement; compare results before comparing speed.
