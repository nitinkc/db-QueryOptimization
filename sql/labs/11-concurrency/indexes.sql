\set ON_ERROR_STOP on
SET search_path = commerce, public;
CREATE INDEX IF NOT EXISTS lab11_orders_status
ON orders (status);
ANALYZE orders;
