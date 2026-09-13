\set ON_ERROR_STOP on
\pset pager off
SET search_path = commerce, public;

SET max_parallel_workers_per_gather = 0;
SET jit = off;
EXPLAIN (ANALYZE, BUFFERS, VERBOSE, SETTINGS)
SELECT product_id, count(*), sum(quantity * unit_price)
FROM order_items GROUP BY product_id;

SET max_parallel_workers_per_gather = 4;
SET min_parallel_table_scan_size = 0;
SET parallel_setup_cost = 0;
SET parallel_tuple_cost = 0;
EXPLAIN (ANALYZE, BUFFERS, VERBOSE, SETTINGS)
SELECT product_id, count(*), sum(quantity * unit_price)
FROM order_items GROUP BY product_id;

SET jit = on;
SET jit_above_cost = 0;
EXPLAIN (ANALYZE, BUFFERS, VERBOSE, SETTINGS)
SELECT product_id, count(*), sum(quantity * unit_price)
FROM order_items GROUP BY product_id;
RESET ALL;

SELECT num_timed, num_requested, write_time, buffers_written
FROM pg_stat_checkpointer;
SELECT wal_records, wal_fpi, wal_bytes FROM pg_stat_wal;
