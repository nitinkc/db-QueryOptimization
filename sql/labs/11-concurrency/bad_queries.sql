SET search_path = commerce, public;
SELECT a.pid, a.wait_event_type, a.wait_event, pg_blocking_pids(a.pid) blockers, a.query
FROM pg_stat_activity a
WHERE cardinality(pg_blocking_pids(a.pid)) > 0;
