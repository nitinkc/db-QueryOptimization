\set ON_ERROR_STOP on
\pset pager off
\echo PostgreSQL optimizes row access and aggregation; BigQuery emphasizes bytes scanned and slots; MongoDB emphasizes document and pipeline shape; Cassandra requires query-first tables.
\echo BigQuery candidate: PARTITION BY DATE(occurred_at), CLUSTER BY customer_id.
\echo MongoDB candidate: compound occurred_at/customer_id index or daily summary documents based on read/write needs.
\echo Cassandra candidate: ((customer_id, activity_day), occurred_at, event_id) with bounded daily partitions.
\echo Compare cost, freshness, write amplification, retention, and operational complexity rather than SQL syntax alone.
