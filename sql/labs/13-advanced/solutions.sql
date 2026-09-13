\set ON_ERROR_STOP on
\pset pager off
SET search_path = commerce, public;
\echo Compare serial, parallel, and forced-JIT plans. Include worker launch, partial aggregates, planning/JIT overhead, buffers, and total time.
EXPLAIN (ANALYZE, BUFFERS, VERBOSE, SETTINGS)
SELECT product_id, count(*), sum(quantity * unit_price)
FROM order_items GROUP BY product_id;
\echo Parallelism and JIT trade startup work for potential CPU savings; throughput under concurrency matters more than one forced test.
\echo Covering indexes, materialized views, caching, replicas, and precomputation solve different read patterns and add freshness or write costs.
