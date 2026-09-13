\set ON_ERROR_STOP on
CREATE EXTENSION IF NOT EXISTS pg_stat_statements;
DROP SCHEMA IF EXISTS commerce CASCADE;
CREATE SCHEMA commerce;
SET search_path = commerce, public;

CREATE TABLE customers (
  customer_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  email text NOT NULL UNIQUE,
  region text NOT NULL,
  tier text NOT NULL CHECK (tier IN ('standard','silver','gold','enterprise')),
  created_at timestamptz NOT NULL,
  last_active_at timestamptz,
  is_active boolean NOT NULL DEFAULT true
);
CREATE TABLE customer_addresses (
  address_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  customer_id bigint NOT NULL REFERENCES customers,
  address_type text NOT NULL,
  country_code char(2) NOT NULL,
  postal_code text,
  city text NOT NULL,
  is_default boolean NOT NULL DEFAULT false,
  created_at timestamptz NOT NULL
);
CREATE TABLE product_categories (
  category_id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  parent_category_id integer REFERENCES product_categories,
  name text NOT NULL,
  is_active boolean NOT NULL DEFAULT true
);
CREATE TABLE products (
  product_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  category_id integer NOT NULL REFERENCES product_categories,
  sku text NOT NULL UNIQUE,
  name text NOT NULL,
  price numeric(12,2) NOT NULL,
  cost numeric(12,2) NOT NULL,
  status text NOT NULL,
  created_at timestamptz NOT NULL,
  discontinued_at timestamptz
);
CREATE TABLE warehouses (
  warehouse_id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  code text NOT NULL UNIQUE,
  region text NOT NULL
);
CREATE TABLE inventory (
  warehouse_id integer NOT NULL REFERENCES warehouses,
  product_id bigint NOT NULL REFERENCES products,
  quantity_on_hand integer NOT NULL,
  quantity_reserved integer NOT NULL,
  updated_at timestamptz NOT NULL,
  PRIMARY KEY (warehouse_id, product_id)
);
CREATE TABLE orders (
  order_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  customer_id bigint NOT NULL REFERENCES customers,
  shipping_address_id bigint REFERENCES customer_addresses,
  status text NOT NULL,
  channel text NOT NULL,
  subtotal numeric(14,2) NOT NULL,
  discount_amount numeric(14,2) NOT NULL DEFAULT 0,
  tax_amount numeric(14,2) NOT NULL,
  total_amount numeric(14,2) NOT NULL,
  created_at timestamptz NOT NULL,
  updated_at timestamptz NOT NULL
);
CREATE TABLE order_items (
  order_item_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  order_id bigint NOT NULL REFERENCES orders,
  product_id bigint NOT NULL REFERENCES products,
  quantity smallint NOT NULL,
  unit_price numeric(12,2) NOT NULL,
  discount_amount numeric(12,2) NOT NULL DEFAULT 0,
  created_at timestamptz NOT NULL
);
CREATE TABLE payments (
  payment_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  order_id bigint NOT NULL REFERENCES orders,
  provider text NOT NULL,
  status text NOT NULL,
  amount numeric(14,2) NOT NULL,
  attempted_at timestamptz NOT NULL,
  completed_at timestamptz,
  provider_reference text
);
CREATE TABLE shipments (
  shipment_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  order_id bigint NOT NULL REFERENCES orders,
  warehouse_id integer NOT NULL REFERENCES warehouses,
  carrier text NOT NULL,
  tracking_number text,
  status text NOT NULL,
  shipped_at timestamptz,
  delivered_at timestamptz,
  created_at timestamptz NOT NULL
);
CREATE TABLE shipment_events (
  shipment_event_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  shipment_id bigint NOT NULL REFERENCES shipments,
  event_type text NOT NULL,
  location text,
  details jsonb,
  occurred_at timestamptz NOT NULL
);
CREATE TABLE discounts (
  discount_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  code text NOT NULL UNIQUE,
  discount_type text NOT NULL,
  value numeric(12,2) NOT NULL,
  starts_at timestamptz NOT NULL,
  ends_at timestamptz,
  max_uses integer
);
CREATE TABLE reviews (
  review_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  customer_id bigint NOT NULL REFERENCES customers,
  product_id bigint NOT NULL REFERENCES products,
  rating smallint NOT NULL CHECK (rating BETWEEN 1 AND 5),
  title text,
  body text,
  created_at timestamptz NOT NULL
);
CREATE TABLE customer_activity (
  activity_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  customer_id bigint NOT NULL REFERENCES customers,
  activity_type text NOT NULL,
  product_id bigint REFERENCES products,
  session_id uuid,
  metadata jsonb,
  occurred_at timestamptz NOT NULL
);
CREATE TABLE audit_events (
  audit_event_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  entity_type text NOT NULL,
  entity_id bigint NOT NULL,
  action text NOT NULL,
  actor text NOT NULL,
  payload jsonb,
  occurred_at timestamptz NOT NULL
);
