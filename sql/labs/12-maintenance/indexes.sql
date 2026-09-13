\set ON_ERROR_STOP on
SET search_path = commerce, public;
CREATE INDEX IF NOT EXISTS lab12_demo_status
ON lab12_maintenance_demo (status);
ANALYZE lab12_maintenance_demo;
