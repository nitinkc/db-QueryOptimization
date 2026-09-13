SET search_path = commerce, public;
SELECT queryid, calls, mean_exec_time, total_exec_time, rows
FROM pg_stat_statements
ORDER BY total_exec_time DESC LIMIT 10;
SELECT pid, wait_event_type, wait_event, state, query
FROM pg_stat_activity WHERE state <> 'idle';
