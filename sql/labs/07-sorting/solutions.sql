\set ON_ERROR_STOP on
\pset pager off
SET search_path = commerce, public;
\echo Compare sort method, aggregate strategy, memory, batches, and temporary I/O at 2MB and 64MB.
\echo A covering index may reduce heap reads but scans the full index; global work_mem increases multiply across nodes and sessions.
