\set ON_ERROR_STOP on
SET search_path = commerce, public;
CREATE INDEX IF NOT EXISTS lab02_products_lower_sku ON products (lower(sku));
CREATE INDEX IF NOT EXISTS lab02_products_price ON products (price);
CREATE INDEX IF NOT EXISTS lab02_products_active_sku ON products (sku) WHERE status = 'active';
CREATE INDEX IF NOT EXISTS lab02_products_sku_hash ON products USING hash (sku);
CREATE INDEX IF NOT EXISTS lab02_products_name_search ON products USING gin (to_tsvector('simple', name));
ANALYZE products;
