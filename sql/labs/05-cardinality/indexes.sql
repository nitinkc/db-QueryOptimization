\set ON_ERROR_STOP on
SET search_path = commerce, public;
CREATE STATISTICS IF NOT EXISTS lab05_orders_customer_status (dependencies, mcv)
ON customer_id, status FROM orders;
CREATE INDEX IF NOT EXISTS lab05_orders_customer_status_created
ON orders (customer_id, status, created_at DESC);
ANALYZE orders;
