\set ON_ERROR_STOP on
SET search_path = commerce, public;
CREATE INDEX IF NOT EXISTS lab08_orders_created_id
ON orders (created_at DESC, order_id DESC);
ANALYZE orders;
