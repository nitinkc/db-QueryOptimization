\set ON_ERROR_STOP on
SET search_path = commerce, public;
CREATE INDEX IF NOT EXISTS lab03_orders_customer_status_created
ON orders (customer_id, status, created_at DESC)
INCLUDE (total_amount);
ANALYZE orders;
