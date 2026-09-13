\set ON_ERROR_STOP on
SET search_path = commerce, public;
CREATE INDEX IF NOT EXISTS lab13_items_product_cover
ON order_items (product_id) INCLUDE (quantity, unit_price);
ANALYZE order_items;
