\set ON_ERROR_STOP on
\pset pager off
SET search_path = commerce, public;
DROP TABLE IF EXISTS lab12_maintenance_demo;
CREATE TABLE lab12_maintenance_demo AS SELECT * FROM orders LIMIT 5000;
ALTER TABLE lab12_maintenance_demo ADD PRIMARY KEY (order_id);

UPDATE lab12_maintenance_demo SET updated_at = clock_timestamp();
UPDATE lab12_maintenance_demo SET updated_at = clock_timestamp();
UPDATE lab12_maintenance_demo SET updated_at = clock_timestamp();

SELECT pg_stat_clear_snapshot();
SELECT relname, n_live_tup, n_dead_tup, last_vacuum, last_autovacuum, last_analyze
FROM pg_stat_user_tables WHERE relname = 'lab12_maintenance_demo';
SELECT pg_size_pretty(pg_total_relation_size('lab12_maintenance_demo')) AS total_size;

ANALYZE lab12_maintenance_demo;
VACUUM (ANALYZE) lab12_maintenance_demo;
SELECT pg_stat_clear_snapshot();
SELECT relname, n_live_tup, n_dead_tup, last_vacuum, last_analyze
FROM pg_stat_user_tables WHERE relname = 'lab12_maintenance_demo';
