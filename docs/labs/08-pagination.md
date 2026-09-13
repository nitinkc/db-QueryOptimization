# Lab 08 — Pagination

## Scenario

An API requests 50 orders after skipping 400,000 rows. Although the response is small, offset pagination still requires PostgreSQL to visit and discard preceding entries.

## Run the exercise

```bash
make shell
\i sql/labs/08-pagination/bad_queries.sql
```

## Investigate

1. Compare execution at small and large offsets.
2. Record rows processed versus rows returned.
3. Check whether an index avoids sorting but not offset work.
4. Design a stable keyset cursor using the ordering key.
5. Consider duplicate sort values and concurrent inserts when choosing a cursor.

## Diagnostic question

How does work grow with offset, and which plan metric proves that returning only 50 rows does not make the query cheap?

[Previous: Sort and aggregate](07-sorting.md) · [Next: Partitioning](09-partitioning.md)
