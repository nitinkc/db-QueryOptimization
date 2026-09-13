SET search_path = commerce, public;
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_orders_customer_status_created
ON orders (customer_id, status, created_at DESC)
INCLUDE (total_amount);
ANALYZE orders;
