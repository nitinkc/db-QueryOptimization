\set ON_ERROR_STOP on
SET search_path = commerce, public;
CREATE INDEX IF NOT EXISTS lab10_orders_status_created
ON orders (status, created_at DESC);
ANALYZE orders;
