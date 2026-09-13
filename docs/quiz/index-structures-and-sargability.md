# Index structures and SARGability

## Source reference

These questions cover and PostgreSQL-adapt the concepts in [SQL/Query Optimization by Nitin K Chaurasia](https://nitinkc.github.io/sql/query-optimization/). Read the [source alignment and terminology notes](../concepts/query-optimization-source.md) before treating cross-engine index names as PostgreSQL features.

<quiz>
Which predicates can ordinarily use a B-tree range search on an indexed numeric column?
- [x] `price = 50`
- [x] `price BETWEEN 40 AND 60`
- [x] `price IN (40, 50, 60)`
- [ ] `price + 10 = 60` without a matching expression index

SARGable predicates expose indexed values directly to an index-supported operator.
</quiz>

<quiz>
Why can `name LIKE '%interview%'` fail to use a normal B-tree search?
- [x] The unknown leading characters provide no left-anchored search key
- [ ] `LIKE` always forces a sequential scan
- [ ] Text cannot be indexed
- [ ] Wildcards disable PostgreSQL statistics

A prefix pattern such as `name LIKE 'interview%'` may use a suitable B-tree/operator class; substring search often needs trigram or full-text design.
</quiz>

<quiz>
What is true of `<>` and `NOT` predicates?
- [ ] PostgreSQL refuses to execute them
- [x] They often match a large fraction of the table, making a sequential scan rational
- [ ] They always use a hash index
- [ ] They are equivalent to primary keys

The issue is commonly low selectivity, not a syntactic prohibition.
</quiz>

<quiz>
How does PostgreSQL differ from systems with a permanently clustered index?
- [x] `CLUSTER` rewrites a table once, but later writes do not maintain physical index order
- [ ] Every PostgreSQL primary key permanently orders heap rows
- [ ] PostgreSQL tables can have many permanent physical orders
- [ ] PostgreSQL has no heap storage

An index supplies logical order; heap physical order can drift after `CLUSTER`.
</quiz>

<quiz>
What does a PostgreSQL Bitmap Index Scan create?
- [ ] A persistent Oracle-style bitmap index
- [x] An execution-time bitmap of matching heap locations from an ordinary index
- [ ] A replacement table
- [ ] A transaction lock map

Bitmap scans can combine conditions and batch heap access without defining a bitmap index type.
</quiz>

<quiz>
Which index type supports equality but not B-tree range ordering?
- [ ] GIN
- [x] Hash
- [ ] Primary key
- [ ] Covering

PostgreSQL hash indexes are equality-oriented; B-tree remains more versatile for most scalar workloads.
</quiz>

<quiz>
A partial index is most useful when:
- [x] A stable predicate selects a valuable subset used repeatedly by queries
- [ ] Every row must be represented
- [ ] Queries never include its predicate
- [ ] Physical table order must be permanent

The query predicate must imply the partial-index predicate, and omitted rows reduce size and write work.
</quiz>

<quiz>
What makes an index covering for a particular query?
- [x] It contains searchable keys plus all columns needed by that query
- [ ] It includes every table column by definition
- [ ] It physically sorts the heap forever
- [ ] It prevents MVCC heap checks

Coverage is query-specific. Visibility-map state still controls whether an index-only scan needs heap fetches.
</quiz>

<quiz>
Which PostgreSQL design typically supports full-text search?
- [ ] Hash index on raw text
- [x] A `tsvector` expression or column indexed with GIN or GiST
- [ ] Primary key on string length
- [ ] Bitmap index on every word

Full-text search tokenizes and normalizes documents instead of treating them as simple left-anchored strings.
</quiz>

<quiz>
Which PostgreSQL families commonly support spatial or geometric access?
- [x] GiST
- [x] SP-GiST
- [ ] Only B-tree
- [ ] WAL

Exact choices depend on the geometric type and operator class; PostGIS commonly extends these capabilities.
</quiz>

<quiz>
What are dense and sparse indexes in general database terminology?
- [x] Dense indexes represent every search-key value or record position at the relevant level
- [x] Sparse indexes represent selected keys or blocks and rely on ordered storage between entries
- [ ] PostgreSQL commands selected with `CREATE DENSE INDEX`
- [ ] Synonyms for hash and B-tree

They are storage-design concepts, not PostgreSQL `CREATE INDEX` keywords.
</quiz>

<quiz>
Why should indexes not be added solely because a column appears in `WHERE`, `JOIN`, or `ORDER BY`?
- [x] Selectivity, workload frequency, existing prefixes, size, and write cost determine value
- [ ] Such columns cannot be indexed
- [ ] PostgreSQL permits only one index per table
- [ ] Indexes affect reads but never writes

Every index consumes storage and adds maintenance to inserts, updates, deletes, vacuum, and caching.
</quiz>

[Return to quiz overview](index.md)
