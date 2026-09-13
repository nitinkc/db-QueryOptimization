\set ON_ERROR_STOP on
SET search_path = commerce, public;
CREATE INDEX IF NOT EXISTS lab14_activity_time_customer
ON customer_activity (occurred_at, customer_id);
ANALYZE customer_activity;
