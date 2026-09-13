\set ON_ERROR_STOP on
SET search_path = commerce, public;
SELECT count(*) FROM final_orders WHERE status = 'completed';
SELECT customer_id, sum(total_amount) FROM final_orders GROUP BY customer_id ORDER BY sum(total_amount) DESC LIMIT 100;
SELECT order_id, total_amount FROM final_orders WHERE customer_id = 1 ORDER BY created_at DESC LIMIT 50;
