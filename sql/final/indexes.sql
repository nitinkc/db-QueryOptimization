\set ON_ERROR_STOP on
SET search_path = commerce, public;
CREATE STATISTICS IF NOT EXISTS final_orders_customer_status_stats (dependencies, mcv)
ON customer_id, status FROM final_orders;
CREATE INDEX IF NOT EXISTS final_orders_customer_status_created
ON final_orders (customer_id, status, created_at DESC)
INCLUDE (total_amount);
ANALYZE final_orders;
