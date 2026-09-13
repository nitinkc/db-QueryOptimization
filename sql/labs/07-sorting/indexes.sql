\set ON_ERROR_STOP on
SET search_path = commerce, public;
CREATE INDEX IF NOT EXISTS lab07_orders_customer_cover
ON orders (customer_id) INCLUDE (total_amount);
ANALYZE orders;
