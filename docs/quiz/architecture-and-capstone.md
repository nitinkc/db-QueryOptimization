# Architecture and capstone

Complete Lab 14 and the final simulation first.

<quiz>
Which metric is especially central to BigQuery optimization and cost?
- [ ] Heap fetches
- [x] Bytes scanned
- [ ] Dead tuples
- [ ] Row locks

Partition pruning and clustering can reduce scanned data; PostgreSQL access-path intuition does not transfer mechanically.
</quiz>

<quiz>
Why might MongoDB embed data that PostgreSQL would normalize?
- [x] Document boundaries can optimize a known access pattern
- [ ] MongoDB cannot create indexes
- [ ] Embedding guarantees smaller records
- [ ] Joins are always incorrect

Embedding trades read locality against duplication, document growth, and update complexity.
</quiz>

<quiz>
What should drive a Cassandra table's partition and clustering keys?
- [ ] Third normal form
- [x] The specific bounded query pattern
- [ ] Ad hoc joins expected later
- [ ] PostgreSQL's current composite index

Cassandra commonly uses denormalized query tables and requires bounded partitions.
</quiz>

<quiz>
During an incident, an application deployment correlates with latency. What is the correct conclusion?
- [ ] The deployment is the root cause
- [x] It is evidence that prioritizes a hypothesis, not proof of causation
- [ ] Database evidence is no longer needed
- [ ] Roll back every correlated deployment

Construct a timeline, seek disconfirming evidence, and separate root cause from contributing factors.
</quiz>

<quiz>
Which items belong in a production optimization proposal?
- [x] Expected plan and resource change
- [x] Correctness validation
- [x] Operational risk and rollback
- [x] Regression monitoring

A faster local plan is not a production rollout strategy.
</quiz>

<quiz>
When should optimization move beyond SQL and indexes?
- [x] When measured constraints belong to workload shape, freshness needs, contention, or architecture
- [ ] As soon as a query exceeds one second
- [ ] Whenever PostgreSQL chooses a sequential scan
- [ ] Before establishing a baseline

Classify remedies at the SQL, database, application, and architecture layers and justify the boundary with evidence.
</quiz>

<quiz>
The final proof of an optimization is [[measurement]].

---

Measurement includes repeated before-and-after evidence, equivalent results, representative parameters, and regression checks—not intuition.
</quiz>

[Previous: Production operations](production-operations.md) · [Return to quiz index](index.md)
