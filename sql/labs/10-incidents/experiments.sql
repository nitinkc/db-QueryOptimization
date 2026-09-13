\set ON_ERROR_STOP on
\pset pager off
SET search_path = commerce, public;

\echo A: latency spike and B: CPU saturation
SELECT queryid, calls, mean_exec_time, total_exec_time, rows
FROM pg_stat_statements ORDER BY total_exec_time DESC LIMIT 10;

\echo C: I/O spike
SELECT backend_type, object, context, reads, read_time, writes, write_time
FROM pg_stat_io WHERE reads > 0 OR writes > 0 ORDER BY read_time + write_time DESC NULLS LAST;

\echo D: fast yesterday, slow today
SELECT relname, n_live_tup, n_dead_tup, last_analyze, last_autovacuum
FROM pg_stat_user_tables WHERE schemaname = 'commerce';

\echo E: index ignored and F: scale sensitivity
EXPLAIN (ANALYZE, BUFFERS, VERBOSE)
SELECT count(*) FROM orders WHERE status = 'completed';

\echo G: one customer dominates
SELECT customer_id, count(*) FROM orders GROUP BY customer_id ORDER BY count(*) DESC LIMIT 10;

\echo H: parameter sensitivity
SELECT customer_id FROM orders GROUP BY customer_id ORDER BY count(*) DESC LIMIT 1 \gset hot_
SELECT customer_id FROM orders GROUP BY customer_id ORDER BY count(*) ASC LIMIT 1 \gset cold_
PREPARE incident_customer(bigint) AS SELECT * FROM orders WHERE customer_id = $1;
EXPLAIN (ANALYZE, BUFFERS) EXECUTE incident_customer(:hot_customer_id);
EXPLAIN (ANALYZE, BUFFERS) EXECUTE incident_customer(:cold_customer_id);
DEALLOCATE incident_customer;

SELECT pid, wait_event_type, wait_event, state, query
FROM pg_stat_activity WHERE state <> 'idle';
