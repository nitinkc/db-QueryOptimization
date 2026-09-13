\set ON_ERROR_STOP on
SET search_path = commerce, public;
CREATE INDEX IF NOT EXISTS lab06_orders_customer_status
ON orders (customer_id, status);
ANALYZE orders;
