# Knowledge checks

These quizzes test diagnostic reasoning rather than memorized tuning rules. Complete the associated labs before attempting each checkpoint.

## Referenced material

The index-focused checkpoints cover and PostgreSQL-adapt [SQL/Query Optimization by Nitin K Chaurasia](https://nitinkc.github.io/sql/query-optimization/). The [source alignment guide](../concepts/query-optimization-source.md) maps every article concept and explains cross-engine terminology differences.

| Checkpoint | Labs | Focus |
|---|---|---|
| [Plans and indexes](plans-and-indexes.md) | 01–03 | Evidence, scans, expression and composite indexes |
| [Index structures and SARGability](index-structures-and-sargability.md) | 02–03 | Cross-engine index types, predicates, and PostgreSQL distinctions |
| [Joins and estimates](joins-and-estimates.md) | 04–06 | Row multiplication, cardinality, rewrites |
| [Resources and scale](resources-and-scale.md) | 07–09 | Memory, pagination, partitioning |
| [Production operations](production-operations.md) | 10–13 | Incidents, waits, maintenance, advanced execution |
| [Architecture and capstone](architecture-and-capstone.md) | 14 and final | Engine models, rollout, regression prevention |

Quiz progress and answers are stored locally in your browser. Reset progress when repeating the curriculum so that you must reason through each question again.

!!! tip "Learning rule"
    Do not guess until something turns green. State why each rejected choice is wrong and identify the evidence you would gather in a real investigation.
