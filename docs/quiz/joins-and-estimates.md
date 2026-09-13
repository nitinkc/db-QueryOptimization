# Joins and estimates

Complete Labs 04–06 first.

<quiz>
An order has four items and two payment records. How many rows can joining orders to both child tables produce for that order before aggregation?
- [ ] 2
- [ ] 4
- [x] 8
- [ ] 6

Independent one-to-many joins multiply child rows. Confirm whether that multiplication also changes business semantics.
</quiz>

<quiz>
A report only needs order counts by customer region. Which optimization should be considered before tuning join algorithms?
- [x] Remove joins whose columns and existence are not required
- [ ] Force a merge join
- [ ] Increase `work_mem`
- [ ] Add every foreign key to `GROUP BY`

Eliminating unnecessary work can improve both correctness and performance.
</quiz>

<quiz>
A nested loop processes 100 estimated outer rows but 1,000,000 actual rows. What is the likely upstream issue?
- [ ] The executor ignored the plan
- [x] Cardinality estimation was materially wrong
- [ ] Nested loops never use indexes
- [ ] Buffers are measured incorrectly

Join choices depend on estimated input sizes. Find where estimates first diverge substantially.
</quiz>

<quiz>
Which data properties can make combined-predicate estimates inaccurate?
- [x] Correlation between columns
- [x] Skew and hot values
- [x] Stale statistics
- [ ] SQL keyword capitalization

Ordinary per-column statistics may not capture dependencies or combinations.
</quiz>

<quiz>
What can extended statistics improve?
- [ ] Physical row ordering
- [x] Estimates for correlated predicates
- [ ] Lock acquisition order
- [ ] WAL durability

Extended statistics provide dependency or multivariate-frequency evidence to the planner; they are not an access path.
</quiz>

<quiz>
Why can `EXISTS` outperform a correlated `count(*) > 0` check?
- [ ] `EXISTS` ignores transaction visibility
- [x] It can stop once one qualifying row establishes existence
- [ ] It always uses a hash join
- [ ] It changes duplicate semantics in the outer result

First prove semantic equivalence, then compare loops, rows, and buffers.
</quiz>

[Previous: Plans and indexes](plans-and-indexes.md) · [Next: Resources and scale](resources-and-scale.md)
