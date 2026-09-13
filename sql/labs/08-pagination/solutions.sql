\set ON_ERROR_STOP on
\pset pager off
SET search_path = commerce, public;
\echo OFFSET discards preceding rows; keyset pagination seeks from the last stable ordering key.
\echo Compare rows visited and buffers as offsets grow. Use (created_at, order_id) as a deterministic cursor for newest-first APIs.
