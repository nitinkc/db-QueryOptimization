\set ON_ERROR_STOP on
\pset pager off
SET search_path = commerce, public;
CREATE TABLE IF NOT EXISTS lab11_lock_target (
  id integer PRIMARY KEY,
  value text NOT NULL
);
INSERT INTO lab11_lock_target VALUES (1, 'baseline') ON CONFLICT (id) DO UPDATE SET value = EXCLUDED.value;

\echo Session A: BEGIN; UPDATE commerce.lab11_lock_target SET value = 'held' WHERE id = 1; keep transaction open.
\echo Session B: BEGIN; UPDATE commerce.lab11_lock_target SET value = 'waiting' WHERE id = 1;
\echo Session C: run sql/labs/11-concurrency/bad_queries.sql and the query below.
SELECT blocked.pid AS blocked_pid, blocker.pid AS blocker_pid,
       blocked.wait_event_type, blocked.wait_event,
       now() - blocked.query_start AS blocked_for,
       blocker.state AS blocker_state, blocker.query AS blocker_query
FROM pg_stat_activity blocked
CROSS JOIN LATERAL unnest(pg_blocking_pids(blocked.pid)) blocker_pid
JOIN pg_stat_activity blocker ON blocker.pid = blocker_pid;
\echo End Session A with ROLLBACK, observe Session B continue, then ROLLBACK Session B.
