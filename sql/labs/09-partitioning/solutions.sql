\set ON_ERROR_STOP on
\pset pager off
SET search_path = commerce, public;
\echo Test a time index before accepting partitioning migration and lifecycle complexity.
EXPLAIN (ANALYZE, BUFFERS, VERBOSE)
SELECT count(*) FROM customer_activity
WHERE occurred_at >= now() - interval '1 day';
\echo At larger scale, range partitions on occurred_at can support pruning and retention, but partitioning does not eliminate work inside selected partitions.
