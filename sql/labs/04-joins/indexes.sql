\set ON_ERROR_STOP on
SET search_path = commerce, public;
CREATE INDEX IF NOT EXISTS lab04_orders_created_customer
ON orders (created_at, customer_id);
ANALYZE orders;
