\set ON_ERROR_STOP on
SET search_path = commerce, public;
DROP TABLE IF EXISTS final_orders;
CREATE TABLE final_orders AS
SELECT * FROM orders ORDER BY order_id LIMIT 500000;
CREATE INDEX final_orders_status_idx ON final_orders (status);
ANALYZE final_orders;

INSERT INTO final_orders
SELECT order_id, 1, shipping_address_id, 'completed', channel,
       subtotal, discount_amount, tax_amount, total_amount,
       now() - random() * interval '1 hour', now()
FROM orders ORDER BY order_id LIMIT 10000;

DROP TABLE IF EXISTS final_lock_target;
CREATE TABLE final_lock_target (id integer PRIMARY KEY, value text NOT NULL);
INSERT INTO final_lock_target VALUES (1, 'ready');
