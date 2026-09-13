\set ON_ERROR_STOP on
SET search_path = commerce, public;
CREATE INDEX IF NOT EXISTS lab09_activity_occurred
ON customer_activity (occurred_at);
ANALYZE customer_activity;
