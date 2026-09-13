\set ON_ERROR_STOP on
\timing on
SET search_path = commerce, public;
SET synchronous_commit = off;
SELECT setseed(0.4242);

INSERT INTO product_categories (name)
SELECT 'Category ' || g FROM generate_series(1, 200) g;
INSERT INTO warehouses (code, region)
SELECT 'WH-' || lpad(g::text, 3, '0'), (ARRAY['NA','EU','APAC','LATAM'])[1 + (g % 4)] FROM generate_series(1, 20) g;

INSERT INTO customers (email, region, tier, created_at, last_active_at, is_active)
SELECT 'customer-' || g || '@example.test',
       (ARRAY['NA','NA','NA','EU','EU','APAC','LATAM'])[1 + floor(random()*7)::int],
       CASE WHEN g <= greatest(10, :customers::bigint / 10000) THEN 'enterprise'
            WHEN random() < .03 THEN 'gold' WHEN random() < .12 THEN 'silver' ELSE 'standard' END,
       now() - (power(random(), .55) * interval '6 years'),
       now() - (power(random(), 3) * interval '365 days'), random() > .03
FROM generate_series(1, :customers::bigint) g;

INSERT INTO customer_addresses (customer_id, address_type, country_code, postal_code, city, is_default, created_at)
SELECT customer_id, 'shipping', CASE region WHEN 'NA' THEN 'US' WHEN 'EU' THEN 'DE' WHEN 'APAC' THEN 'IN' ELSE 'BR' END,
       lpad((customer_id % 100000)::text, 5, '0'), 'City ' || (customer_id % 500), true, created_at
FROM customers;

INSERT INTO products (category_id, sku, name, price, cost, status, created_at, discontinued_at)
SELECT 1 + floor(power(random(), 2) * 200)::int, 'SKU-' || lpad(g::text, 9, '0'), 'Product ' || g,
       round((5 + power(random(), 2) * 995)::numeric, 2), round((2 + power(random(), 2) * 500)::numeric, 2),
       CASE WHEN random() < .94 THEN 'active' WHEN random() < .7 THEN 'discontinued' ELSE 'draft' END,
       now() - (random() * interval '5 years'), NULL
FROM generate_series(1, :products::bigint) g;

INSERT INTO inventory (warehouse_id, product_id, quantity_on_hand, quantity_reserved, updated_at)
SELECT 1 + (p.product_id % 20)::int, p.product_id, floor(random()*1000)::int, floor(random()*50)::int, now() - random()*interval '7 days'
FROM products p;

INSERT INTO orders (customer_id, shipping_address_id, status, channel, subtotal, discount_amount, tax_amount, total_amount, created_at, updated_at)
SELECT c, c,
       CASE WHEN random() < .68 THEN 'completed' WHEN random() < .78 THEN 'shipped' WHEN random() < .88 THEN 'processing'
            WHEN random() < .96 THEN 'cancelled' ELSE 'pending' END,
       (ARRAY['web','web','web','mobile','marketplace'])[1 + floor(random()*5)::int],
       amount, round((amount * random() * .15)::numeric,2), round((amount*.08)::numeric,2), round((amount*1.08)::numeric,2), ts, ts + random()*interval '3 days'
FROM (
  SELECT g,
         CASE WHEN random() < .18 THEN 1 + floor(power(random(), 4) * greatest(10, :customers::bigint / 1000))::bigint
              ELSE 1 + floor(random() * :customers::bigint)::bigint END c,
         round((10 + power(random(),1.8)*1500)::numeric,2) amount,
         now() - (power(random(),3.5) * interval '5 years') ts
  FROM generate_series(1, :orders::bigint) g
) s;

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_amount, created_at)
SELECT o.order_id,
       CASE WHEN random() < .35 THEN 1 + floor(power(random(),5) * greatest(20, :products::bigint / 100))::bigint
            ELSE 1 + floor(random() * :products::bigint)::bigint END,
       1 + floor(random()*3)::smallint, round((5 + random()*500)::numeric,2), 0, o.created_at
FROM orders o CROSS JOIN LATERAL generate_series(1, 2 + (o.order_id % 5)::int) n;

INSERT INTO payments (order_id, provider, status, amount, attempted_at, completed_at, provider_reference)
SELECT order_id, (ARRAY['stripe','adyen','paypal'])[1 + (order_id % 3)::int],
       CASE WHEN status = 'cancelled' THEN 'failed' ELSE 'captured' END, total_amount, created_at,
       CASE WHEN status = 'cancelled' THEN NULL ELSE created_at + interval '3 seconds' END, 'PAY-' || order_id
FROM orders;

INSERT INTO shipments (order_id, warehouse_id, carrier, tracking_number, status, shipped_at, delivered_at, created_at)
SELECT order_id, 1 + (order_id % 20)::int, (ARRAY['ups','fedex','dhl'])[1 + (order_id % 3)::int], 'TRK-' || order_id,
       CASE WHEN status = 'completed' THEN 'delivered' WHEN status = 'shipped' THEN 'in_transit' ELSE 'created' END,
       created_at + interval '1 day', CASE WHEN status = 'completed' THEN created_at + interval '4 days' END, created_at
FROM orders WHERE status IN ('completed','shipped');

INSERT INTO shipment_events (shipment_id, event_type, location, details, occurred_at)
SELECT s.shipment_id, (ARRAY['created','picked_up','in_transit','delivered'])[n], 'Hub ' || (s.shipment_id % 100), '{}'::jsonb,
       s.created_at + n * interval '1 day'
FROM shipments s CROSS JOIN LATERAL generate_series(1, CASE WHEN s.status='delivered' THEN 4 ELSE 3 END) n;

INSERT INTO customer_activity (customer_id, activity_type, product_id, session_id, metadata, occurred_at)
SELECT CASE WHEN random() < .25 THEN 1 + floor(power(random(),5) * greatest(10, :customers::bigint / 1000))::bigint
            ELSE 1 + floor(random()*:customers::bigint)::bigint END,
       (ARRAY['page_view','page_view','page_view','search','add_to_cart','checkout'])[1 + floor(random()*6)::int],
       1 + floor(power(random(),3)*:products::bigint)::bigint, NULL, '{}'::jsonb,
       now() - power(random(),4)*interval '2 years'
FROM generate_series(1, :activities::bigint);

INSERT INTO reviews (customer_id, product_id, rating, title, body, created_at)
SELECT 1 + floor(random()*:customers::bigint)::bigint, 1 + floor(power(random(),3)*:products::bigint)::bigint,
       1 + floor(random()*5)::smallint, 'Review', 'Generated lab review', now() - random()*interval '3 years'
FROM generate_series(1, greatest(100, :orders::bigint / 10));

INSERT INTO discounts (code, discount_type, value, starts_at, ends_at, max_uses)
SELECT 'PROMO-' || g, 'percent', 5 + (g % 30), now() - interval '1 year', now() + interval '1 year', 1000 + g
FROM generate_series(1, 1000) g;

INSERT INTO audit_events (entity_type, entity_id, action, actor, payload, occurred_at)
SELECT 'order', order_id, 'status_changed', 'system', jsonb_build_object('status', status), updated_at
FROM orders WHERE order_id % 5 = 0;

ANALYZE;
