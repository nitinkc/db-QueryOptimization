# Resources and scale

Complete Labs 07–09 first.

<quiz>
What is the clearest evidence that a sort exceeded memory?
- [ ] A high planner cost
- [x] An external sort method with temporary reads or writes
- [ ] An index exists
- [ ] The query has `ORDER BY`

Inspect sort method, disk usage, temporary I/O, and memory in the actual plan.
</quiz>

<quiz>
Why is globally increasing `work_mem` risky?
- [ ] It disables indexes
- [x] It may be consumed by multiple nodes across many concurrent sessions
- [ ] It permanently rewrites tables
- [ ] It prevents parallel execution

Evaluate concurrent worst-case memory, not only one query's improvement.
</quiz>

<quiz>
A query uses `LIMIT 50 OFFSET 500000`. What work usually grows with the offset?
- [x] Rows visited and discarded before returning the page
- [ ] Number of columns in the table
- [ ] Transaction isolation level
- [ ] PostgreSQL startup time

An ordered index can avoid sorting without eliminating offset traversal.
</quiz>

<quiz>
Which properties are required for a robust keyset cursor?
- [x] Stable deterministic ordering
- [x] Values from the last returned row
- [ ] A total row count on every request
- [ ] A sequential scan

Use a unique tie-breaker when the primary ordering value can repeat.
</quiz>

<quiz>
When does partitioning most directly reduce query work?
- [ ] Whenever a table has more than one million rows
- [x] When predicates allow irrelevant partitions to be pruned
- [ ] When every partition is scanned
- [ ] Whenever the query returns few columns

Partitioning is primarily data organization and lifecycle management; it is not a universal speed switch.
</quiz>

<quiz>
Which costs belong in a partitioning decision?
- [x] Migration and routing complexity
- [x] Per-partition indexes and maintenance
- [x] Retention and archival operations
- [ ] Only the baseline query's planner cost

Compare partitioning with simpler indexes and measure at representative scale.
</quiz>

[Previous: Joins and estimates](joins-and-estimates.md) · [Next: Production operations](production-operations.md)
