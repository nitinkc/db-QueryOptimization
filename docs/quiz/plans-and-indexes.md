# Plans and indexes

Complete [Labs 01–03](../curriculum.md) first.

## Source reference

Several index and full-scan questions apply concepts from [SQL/Query Optimization by Nitin K Chaurasia](https://nitinkc.github.io/sql/query-optimization/) using PostgreSQL evidence and terminology.

<quiz>
A query returns 50 rows, but a plan node processes 500,000 rows. Which number is more useful for locating wasted work?
- [ ] Final result size
- [x] Actual rows processed by the node
- [ ] Planner cost alone
- [ ] Number of selected columns

Result size does not reveal intermediate work. Inspect actual rows, loops, filtering, buffers, and time by node.
</quiz>

<quiz>
Which statements about `EXPLAIN ANALYZE` are true?
- [x] It executes the statement
- [x] It reports actual row counts and loops
- [ ] Its cost values are elapsed milliseconds
- [ ] One run proves a production improvement

Planner cost uses abstract units. Repeat measurements and review side effects before running it in production.
</quiz>

<quiz>
PostgreSQL chooses a sequential scan even though an index exists. What is the strongest first response?
- [ ] Disable sequential scans globally
- [ ] Rebuild the index immediately
- [x] Compare selectivity, estimates, table size, rows, and buffers
- [ ] Increase connection limits

A sequential scan can be rational when many rows qualify or the table is small.
</quiz>

<quiz>
Why does an index on `sku` not necessarily support `WHERE lower(sku) = lower(?)`?
- [ ] B-tree indexes cannot index text
- [x] The indexed expression does not match the predicate expression
- [ ] PostgreSQL cannot optimize equality
- [ ] `lower()` always forces a hash join

An expression index on `lower(sku)` can match this predicate, with additional storage and write cost.
</quiz>

<quiz>
For equality on customer and status followed by newest-first ordering, which candidate most directly supports the complete access pattern?
- [x] `(customer_id, status, created_at DESC)`
- [ ] `(created_at, customer_id, status)`
- [ ] `(total_amount)`
- [ ] One separate index per selected column

Equality columns constrain the traversal before the ordering column supplies ordered results.
</quiz>

<quiz>
When can an index-only scan still perform heap fetches?
- [ ] Never
- [x] When visibility-map information cannot prove tuple visibility
- [ ] Only when JIT is disabled
- [ ] Whenever the query has a `LIMIT`

Covering the required columns is necessary but not sufficient; MVCC visibility can still require heap access.
</quiz>

[Next: Joins and estimates](joins-and-estimates.md)
