# Practice: LP3 · M2 Explore fundamentals of Azure Cosmos DB

> 40 questions · try each one before opening the hint, then the answer · [lesson](../content/lessons/lp3m2.md) · [interactive version](https://aryantripathi.dev/dp-900/lp-3/explore-non-relational-data-stores-azure)

## 1. `lp3m2-001`

A team wants a NoSQL database where Microsoft handles provisioning, patching, updates and backups. Which service and model fits?

- **A.** Azure Data Factory, a pipeline tool
- **B.** Azure Files, a file share service
- **C.** SQL Server on an Azure VM, IaaS
- **D.** Azure Cosmos DB, a PaaS service

<details><summary>💡 Hint</summary>

NoSQL and fully managed. Rule out the file share, the pipeline tool and the VM.

</details>

<details><summary>✅ Answer</summary>

**D.** Azure Cosmos DB, a PaaS service

- A: Data Factory moves and transforms data.
- B: Azure Files provides file shares.
- C: A VM is IaaS and relational.
- D: Correct. Cosmos DB is a fully managed NoSQL PaaS service.

Fully managed NoSQL → Cosmos DB (PaaS).

📘 Source: [Describe Azure Cosmos DB](https://learn.microsoft.com/en-us/training/modules/explore-non-relational-data-stores-azure/2-describe-azure-cosmos-db)

</details>

## 2. `lp3m2-002`

In Cosmos DB, which level is the primary unit of storage and scaling, where you set the partition key and throughput?

- **A.** Container
- **B.** Item
- **C.** Database
- **D.** Account

<details><summary>💡 Hint</summary>

It's where you set the partition key, one level above individual records.

</details>

<details><summary>✅ Answer</summary>

**A.** Container

- A: Correct. The container is the primary unit of storage and scaling.
- B: Items are individual entities.
- C: A database groups containers.
- D: The account is the top-level resource.

Partition key + throughput → container.

📘 Source: [Describe Azure Cosmos DB](https://learn.microsoft.com/en-us/training/modules/explore-non-relational-data-stores-azure/2-describe-azure-cosmos-db)

</details>

## 3. `lp3m2-003`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Items in the same Cosmos DB container need identical properties. | ☐ |
| Cosmos DB automatically indexes all item properties by default. | ☐ |
| Cosmos DB is a fully managed PaaS offering. | ☐ |

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Items in the same Cosmos DB container need identical properties. | No | Cosmos DB is schema-agnostic; items can differ. |
| Cosmos DB automatically indexes all item properties by default. | Yes | Learn says so. |
| Cosmos DB is a fully managed PaaS offering. | Yes | Learn says so. |

Schema-agnostic, auto-indexed, fully managed.

📘 Source: [Describe Azure Cosmos DB](https://learn.microsoft.com/en-us/training/modules/explore-non-relational-data-stores-azure/2-describe-azure-cosmos-db)

</details>

## 4. `lp3m2-004`

Order the Cosmos DB resource hierarchy from the top down.

- Account
- Container
- Database
- Items

<details><summary>💡 Hint</summary>

Start with the resource you create in Azure and finish with a single record.

</details>

<details><summary>✅ Answer</summary>

1. Account
2. Database
3. Container
4. Items

Account → database → container → items.

📘 Source: [Describe Azure Cosmos DB](https://learn.microsoft.com/en-us/training/modules/explore-non-relational-data-stores-azure/2-describe-azure-cosmos-db)

</details>

## 5. `lp3m2-005`

A game studio needs low-latency reads and writes for player profiles and leaderboards worldwide. What does Learn say about Cosmos DB for this?

- **A.** It needs complex joins for leaderboards
- **B.** It's a poor fit for gaming
- **C.** It's for analytics, not apps
- **D.** Gaming is a strong fit

<details><summary>✅ Answer</summary>

**D.** Gaming is a strong fit

- A: Leaderboards don't require complex multi-table joins.
- B: Learn lists gaming as a strong fit.
- C: Cosmos DB is an operational app database; Fabric suits large-scale analytics.
- D: Correct. Learn lists gaming (profiles, leaderboards, stats) as a strong fit.

Gaming, IoT, retail, web/mobile → good Cosmos DB fits.

📘 Source: [Describe Azure Cosmos DB](https://learn.microsoft.com/en-us/training/modules/explore-non-relational-data-stores-azure/2-describe-azure-cosmos-db)

</details>

## 6. `lp3m2-006`

How much data can one logical partition in Cosmos DB hold?

- **A.** Up to 20 GB
- **B.** Up to 128 TB
- **C.** Unlimited
- **D.** Up to 1 GB

<details><summary>✅ Answer</summary>

**A.** Up to 20 GB

- A: Correct. Each logical partition can hold up to 20 GB.
- B: 128 TB is the Azure SQL Hyperscale limit.
- C: Logical partitions are capped; accounts can be unlimited.
- D: Learn says 20 GB, not 1 GB.

Logical partition: up to 20 GB.

📘 Source: [Describe Azure Cosmos DB](https://learn.microsoft.com/en-us/training/modules/explore-non-relational-data-stores-azure/2-describe-azure-cosmos-db)

</details>

## 7. `lp3m2-007`

An orders container uses 'country' as its partition key, but 90% of orders come from one country. What's the problem?

- **A.** Data and throughput aren't spread evenly
- **B.** Country values are too long to store
- **C.** Cosmos DB can't index the country property
- **D.** Partition keys have to be numbers

<details><summary>💡 Hint</summary>

A good partition key spreads the work. What happens if one value has 90% of the items?

</details>

<details><summary>✅ Answer</summary>

**A.** Data and throughput aren't spread evenly

- A: Correct. A good partition key has many distinct values and an even spread; this one concentrates data.
- B: Value length isn't the issue.
- C: All properties are indexed by default.
- D: Partition keys don't have to be numbers.

Pick a partition key with many distinct, evenly used values.

📘 Source: [Describe Azure Cosmos DB](https://learn.microsoft.com/en-us/training/modules/explore-non-relational-data-stores-azure/2-describe-azure-cosmos-db)

</details>

## 8. `lp3m2-008`

Match each Cosmos DB level to what it does.

Choices: **Account** · **Database** · **Container** · **Item**

- Top-level Azure resource that can manage unlimited data
- Logical namespace grouping related containers
- Where you set the partition key, throughput, indexing policy and TTL
- A document, row, node or edge, depending on the API

<details><summary>💡 Hint</summary>

The Azure resource, a grouping, the scaling unit, or a single record?

</details>

<details><summary>✅ Answer</summary>

- Top-level Azure resource that can manage unlimited data → **Account**. That's the account.
- Logical namespace grouping related containers → **Database**. That's the database.
- Where you set the partition key, throughput, indexing policy and TTL → **Container**. That's the container.
- A document, row, node or edge, depending on the API → **Item**. That's an item.

Account → database → container → item.

📘 Source: [Describe Azure Cosmos DB](https://learn.microsoft.com/en-us/training/modules/explore-non-relational-data-stores-azure/2-describe-azure-cosmos-db)

</details>

## 9. `lp3m2-009`

A developer is designing a Cosmos DB container. Which TWO settings does Learn say are configured at the container level? (Select two.)

- **A.** The list of Azure regions
- **B.** The account's API choice
- **C.** Partition key
- **D.** Time-to-live (TTL)

<details><summary>✅ Answer</summary>

**C.** Partition key  
**D.** Time-to-live (TTL)

- A: Regions are added to the account.
- B: The API is chosen when creating the account.
- C: Correct. The partition key is set on the container.
- D: Correct. Optional TTL is set on the container.

Container: partition key, throughput, indexing policy, TTL.

📘 Source: [Describe Azure Cosmos DB](https://learn.microsoft.com/en-us/training/modules/explore-non-relational-data-stores-azure/2-describe-azure-cosmos-db)

</details>

## 10. `lp3m2-010`

A data team asks whether they must define a schema and create indexes before loading data into Cosmos DB. What does Learn say?

- **A.** No; Cosmos DB handles both automatically
- **B.** Yes; a fixed schema is required first
- **C.** No; but indexing isn't available at all
- **D.** Yes; each index is created by hand

<details><summary>💡 Hint</summary>

Cosmos DB is flexible about structure, and it does some work for you when data arrives.

</details>

<details><summary>✅ Answer</summary>

**A.** No; Cosmos DB handles both automatically

- A: Correct. No upfront schema; all properties are indexed by default.
- B: Cosmos DB is schema-agnostic.
- C: Indexing is automatic, not missing.
- D: Indexes are maintained automatically.

No upfront schema, automatic indexing.

📘 Source: [Describe Azure Cosmos DB](https://learn.microsoft.com/en-us/training/modules/explore-non-relational-data-stores-azure/2-describe-azure-cosmos-db)

</details>

## 11. `lp3m2-011`

An app depends on complex joins across many tables for its reports. Which service does Learn recommend instead of Cosmos DB?

- **A.** Azure Cosmos DB for Table
- **B.** Azure SQL Database
- **C.** Azure Table Storage
- **D.** Azure Files

<details><summary>💡 Hint</summary>

Complex joins are a strength of relational databases.

</details>

<details><summary>✅ Answer</summary>

**B.** Azure SQL Database

- A: Cosmos DB for Table is key-value.
- B: Correct. Learn: for complex multi-table joins, Azure SQL Database is better suited.
- C: Table Storage has no joins or relationships.
- D: Azure Files stores files.

Complex joins → Azure SQL Database.

📘 Source: [Describe Azure Cosmos DB](https://learn.microsoft.com/en-us/training/modules/explore-non-relational-data-stores-azure/2-describe-azure-cosmos-db)

</details>

## 12. `lp3m2-012`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| A Cosmos DB account is limited to 20 GB of data in total. | ☐ |
| For large-scale analytical workloads, Learn suggests Microsoft Fabric instead of Cosmos DB. | ☐ |
| Depending on the API, items may be called documents, rows, nodes or edges. | ☐ |
| A partition key with very few distinct values usually gives the best balance. | ☐ |

<details><summary>💡 Hint</summary>

20 GB is a limit for a much smaller unit than the account. Few distinct key values create hot spots.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| A Cosmos DB account is limited to 20 GB of data in total. | No | An account can manage unlimited data; 20 GB is the limit per logical partition. |
| For large-scale analytical workloads, Learn suggests Microsoft Fabric instead of Cosmos DB. | Yes | Learn says so. |
| Depending on the API, items may be called documents, rows, nodes or edges. | Yes | Learn says so. |
| A partition key with very few distinct values usually gives the best balance. | No | You want many distinct values with an even spread. |

Unlimited accounts; Fabric for analytics; item names vary by API; spread the partition key.

📘 Source: [Describe Azure Cosmos DB](https://learn.microsoft.com/en-us/training/modules/explore-non-relational-data-stores-azure/2-describe-azure-cosmos-db)

</details>

## 13. `lp3m2-013`

Match each workload to Learn's guidance.

Choices: **Good fit for Cosmos DB** · **Use Azure SQL Database** · **Use Microsoft Fabric**

- High-frequency IoT telemetry ingestion
- Reports built on complex multi-table joins
- Large-scale analytics across the organization
- Shopping carts and product catalogs at any scale

<details><summary>💡 Hint</summary>

Fast flexible apps, heavy joins, or large-scale analysis?

</details>

<details><summary>✅ Answer</summary>

- High-frequency IoT telemetry ingestion → **Good fit for Cosmos DB**. IoT and telemetry are a strong fit.
- Reports built on complex multi-table joins → **Use Azure SQL Database**. Complex joins suit Azure SQL Database.
- Large-scale analytics across the organization → **Use Microsoft Fabric**. Large-scale analytics suit Fabric.
- Shopping carts and product catalogs at any scale → **Good fit for Cosmos DB**. Retail is a strong fit.

Operational, flexible, global → Cosmos DB; joins → SQL; analytics → Fabric.

📘 Source: [Describe Azure Cosmos DB](https://learn.microsoft.com/en-us/training/modules/explore-non-relational-data-stores-azure/2-describe-azure-cosmos-db)

</details>

## 14. `lp3m2-014`

A product catalog has items with very different attributes, and the shape changes often. Which TWO Cosmos DB features help? (Select two.)

- **A.** All properties are indexed automatically
- **B.** It needs manual index creation for each new attribute
- **C.** It's schema-agnostic
- **D.** It requires a fixed schema for fast queries

<details><summary>💡 Hint</summary>

Attributes differ and change often. Which features mean you don't have to plan for each one?

</details>

<details><summary>✅ Answer</summary>

**A.** All properties are indexed automatically  
**C.** It's schema-agnostic

- A: Correct. New properties are indexed automatically.
- B: Indexing is automatic by default.
- C: Correct. Items in a container don't need the same structure.
- D: Cosmos DB doesn't require a fixed schema.

Flexible shapes + automatic indexing.

📘 Source: [Describe Azure Cosmos DB](https://learn.microsoft.com/en-us/training/modules/explore-non-relational-data-stores-azure/2-describe-azure-cosmos-db)

</details>

## 15. `lp3m2-015`

Which Cosmos DB consistency level does Learn say is the most widely used?

- **A.** Session
- **B.** Strong
- **C.** Bounded staleness
- **D.** Eventual

<details><summary>💡 Hint</summary>

It's the balanced default: you always read your own writes.

</details>

<details><summary>✅ Answer</summary>

**A.** Session

- A: Correct. Session is the most widely used level, for single-region and global apps.
- B: Strong is the strictest, not the most used.
- C: Bounded staleness lags by a configured interval.
- D: Eventual is the weakest guarantee.

Most widely used → Session.

📘 Source: [Describe Azure Cosmos DB](https://learn.microsoft.com/en-us/training/modules/explore-non-relational-data-stores-azure/2-describe-azure-cosmos-db)

</details>

## 16. `lp3m2-016`

A banking app needs every read to reflect the most recent write, whatever region it reads from. Which consistency level fits?

- **A.** Eventual
- **B.** Consistent prefix
- **C.** Session
- **D.** Strong

<details><summary>✅ Answer</summary>

**D.** Strong

- A: Eventual is the weakest guarantee.
- B: Consistent prefix may return stale data.
- C: Session guarantees consistency within one client session.
- D: Correct. Strong: every read reflects the most recent write.

Always the latest write → Strong.

📘 Source: [Describe Azure Cosmos DB](https://learn.microsoft.com/en-us/training/modules/explore-non-relational-data-stores-azure/2-describe-azure-cosmos-db)

</details>

## 17. `lp3m2-017`

What unit does Cosmos DB use to measure throughput capacity?

- **A.** IOPS per container
- **B.** Request Units per second (RU/s)
- **C.** Database transaction units (DTUs)
- **D.** vCore seconds

<details><summary>💡 Hint</summary>

It's a single currency that combines CPU, memory and I/O.

</details>

<details><summary>✅ Answer</summary>

**B.** Request Units per second (RU/s)

- A: IOPS isn't Cosmos DB's capacity unit.
- B: Correct. Cosmos DB measures capacity in RU/s.
- C: Cosmos DB uses request units.
- D: vCore seconds appear in Azure SQL's free tier.

Cosmos DB capacity → RU/s.

📘 Source: [Describe Azure Cosmos DB](https://learn.microsoft.com/en-us/training/modules/explore-non-relational-data-stores-azure/2-describe-azure-cosmos-db)

</details>

## 18. `lp3m2-018`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| The regions of a Cosmos DB account are fixed once it's created. | ☐ |
| Users read from the primary region even when a nearer replica exists. | ☐ |
| Every Cosmos DB operation consumes some request units. | ☐ |

<details><summary>💡 Hint</summary>

Regions can be added later. Users are served by the closest copy.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| The regions of a Cosmos DB account are fixed once it's created. | No | You can add Azure regions to an account at any time. |
| Users read from the primary region even when a nearer replica exists. | No | They read from the nearest regional replica. |
| Every Cosmos DB operation consumes some request units. | Yes | Reads, writes, queries and deletes all consume RUs. |

Add regions anytime; read nearby; everything costs RUs.

📘 Source: [Describe Azure Cosmos DB](https://learn.microsoft.com/en-us/training/modules/explore-non-relational-data-stores-azure/2-describe-azure-cosmos-db)

</details>

## 19. `lp3m2-019`

A hobby app gets a few unpredictable bursts of traffic a week, in one region. Which throughput option fits, paying only for RUs consumed?

- **A.** Serverless throughput
- **B.** Multi-region writes enabled
- **C.** Dedicated provisioned throughput
- **D.** Shared database throughput

<details><summary>✅ Answer</summary>

**A.** Serverless throughput

- A: Correct. Serverless suits intermittent, unpredictable traffic; you pay for RUs consumed.
- B: Multi-region writes is a distribution feature.
- C: Dedicated reserves throughput you pay for even when idle.
- D: Shared throughput is still provisioned.

Intermittent, unpredictable, single region → serverless.

📘 Source: [Describe Azure Cosmos DB](https://learn.microsoft.com/en-us/training/modules/explore-non-relational-data-stores-azure/2-describe-azure-cosmos-db)

</details>

## 20. `lp3m2-020`

A startup set up a serverless Cosmos DB account and now wants to add a second region. What does Learn say?

- **A.** Serverless requires multi-region writes
- **B.** Serverless accounts are limited to one region
- **C.** Regions can be added to serverless accounts freely
- **D.** Serverless accounts replicate to all regions by default

<details><summary>💡 Hint</summary>

Serverless is simple, but it has a geographic limit.

</details>

<details><summary>✅ Answer</summary>

**B.** Serverless accounts are limited to one region

- A: Multi-region writes need provisioned throughput.
- B: Correct. Serverless accounts are limited to a single region; use provisioned throughput for global distribution.
- C: Learn says serverless is single-region.
- D: Serverless doesn't replicate to all regions.

Global distribution → provisioned throughput, not serverless.

📘 Source: [Describe Azure Cosmos DB](https://learn.microsoft.com/en-us/training/modules/explore-non-relational-data-stores-azure/2-describe-azure-cosmos-db)

</details>

## 21. `lp3m2-021`

A team has 12 small containers in one database and wants them to share provisioned throughput. Which option fits?

- **A.** Shared throughput at the database level
- **B.** Serverless across regions
- **C.** Dedicated throughput on each container
- **D.** A separate account per container

<details><summary>💡 Hint</summary>

Twelve small containers should share. At which level can throughput be set for all of them?

</details>

<details><summary>✅ Answer</summary>

**A.** Shared throughput at the database level

- A: Correct. Shared throughput is set at the database level and shared across up to 25 containers.
- B: Serverless isn't 'shared provisioned throughput', and it's single-region.
- C: Dedicated reserves throughput per container.
- D: Separate accounts don't share throughput.

Share RU/s across up to 25 containers → shared database throughput.

📘 Source: [Describe Azure Cosmos DB](https://learn.microsoft.com/en-us/training/modules/explore-non-relational-data-stores-azure/2-describe-azure-cosmos-db)

</details>

## 22. `lp3m2-022`

Match each consistency level to its guarantee.

Choices: **Strong** · **Bounded staleness** · **Session** · **Consistent prefix** · **Eventual**

- Every read reflects the most recent write
- Reads lag behind writes by a configured time or version count
- Consistency guaranteed within a single client session
- Never out-of-order, but may be stale
- Replicas converge over time; highest availability

<details><summary>✅ Answer</summary>

- Every read reflects the most recent write → **Strong**. That's Strong.
- Reads lag behind writes by a configured time or version count → **Bounded staleness**. That's Bounded staleness.
- Consistency guaranteed within a single client session → **Session**. That's Session.
- Never out-of-order, but may be stale → **Consistent prefix**. That's Consistent prefix.
- Replicas converge over time; highest availability → **Eventual**. That's Eventual.

Strong → bounded → session → prefix → eventual.

📘 Source: [Describe Azure Cosmos DB](https://learn.microsoft.com/en-us/training/modules/explore-non-relational-data-stores-azure/2-describe-azure-cosmos-db)

</details>

## 23. `lp3m2-023`

A single-region shop app has unpredictable traffic: busy at times, idle for hours at others. Which TWO Cosmos DB options let capacity or cost follow demand? (Select two.)

- **A.** Turning off automatic indexing on every property
- **B.** Autoscale with a maximum RU/s
- **C.** Serverless, for intermittent traffic in one region
- **D.** A fixed schema per container

<details><summary>💡 Hint</summary>

One option scales between limits. The other charges for what you use in a single region.

</details>

<details><summary>✅ Answer</summary>

**B.** Autoscale with a maximum RU/s  
**C.** Serverless, for intermittent traffic in one region

- A: Indexing doesn't set capacity.
- B: Correct. Autoscale adjusts capacity within a maximum you set.
- C: Correct. Serverless charges for RUs consumed.
- D: Cosmos DB is schema-agnostic; schema doesn't set capacity.

Autoscale or serverless to follow demand.

📘 Source: [Describe Azure Cosmos DB](https://learn.microsoft.com/en-us/training/modules/explore-non-relational-data-stores-azure/2-describe-azure-cosmos-db)

</details>

## 24. `lp3m2-024`

A global app enables multi-region writes. What availability SLA does Learn give?

- **A.** 100%
- **B.** 99.9%
- **C.** 99.999%
- **D.** 99.95%

<details><summary>✅ Answer</summary>

**C.** 99.999%

- A: Learn gives 99.999% for multi-region writes, not 100%.
- B: Learn gives 99.999% for multi-region writes.
- C: Correct. Accounts with multi-region writes have a 99.999% availability SLA.
- D: Learn gives 99.999% for multi-region writes.

Multi-region writes → 99.999%.

📘 Source: [Describe Azure Cosmos DB](https://learn.microsoft.com/en-us/training/modules/explore-non-relational-data-stores-azure/2-describe-azure-cosmos-db)

</details>

## 25. `lp3m2-025`

Order these consistency levels from STRONGEST guarantee to WEAKEST.

- Bounded staleness
- Consistent prefix
- Eventual
- Session
- Strong

<details><summary>💡 Hint</summary>

The strongest always returns the latest write. The weakest only promises that copies will match at some point.

</details>

<details><summary>✅ Answer</summary>

1. Strong
2. Bounded staleness
3. Session
4. Consistent prefix
5. Eventual

Strong, bounded staleness, session, consistent prefix, eventual.

📘 Source: [Describe Azure Cosmos DB](https://learn.microsoft.com/en-us/training/modules/explore-non-relational-data-stores-azure/2-describe-azure-cosmos-db)

</details>

## 26. `lp3m2-026`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| One request unit is roughly the cost of reading a 1-KB item by its ID and partition key. | ☐ |
| Reads and writes are guaranteed to complete in under 1 ms at the 99th percentile. | ☐ |
| Shared throughput can be shared across up to 250 containers. | ☐ |
| Eventual consistency gives the highest availability of the five levels. | ☐ |

<details><summary>💡 Hint</summary>

The latency promise is in milliseconds, but not that low. Shared throughput has a container limit well below 250.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| One request unit is roughly the cost of reading a 1-KB item by its ID and partition key. | Yes | Learn says so. |
| Reads and writes are guaranteed to complete in under 1 ms at the 99th percentile. | No | Learn: under 10 ms at the 99th percentile. |
| Shared throughput can be shared across up to 250 containers. | No | Up to 25 containers. |
| Eventual consistency gives the highest availability of the five levels. | Yes | Learn says so. |

RU ≈ 1-KB point read; <10 ms p99; 25 containers; eventual = most available.

📘 Source: [Describe Azure Cosmos DB](https://learn.microsoft.com/en-us/training/modules/explore-non-relational-data-stores-azure/2-describe-azure-cosmos-db)

</details>

## 27. `lp3m2-027`

Which Cosmos DB API is the native API, storing JSON documents queried with SQL-like syntax?

- **A.** NoSQL (native)
- **B.** MongoDB
- **C.** Apache Gremlin
- **D.** Apache Cassandra

<details><summary>✅ Answer</summary>

**A.** NoSQL (native)

- A: Correct. Cosmos DB for NoSQL is the native API.
- B: MongoDB uses BSON and MQL.
- C: Gremlin is for graphs.
- D: Cassandra uses column families and CQL.

Native API → NoSQL (formerly SQL API).

📘 Source: [Identify Azure Cosmos DB APIs](https://learn.microsoft.com/en-us/training/modules/explore-non-relational-data-stores-azure/3-cosmos-db-apis)

</details>

## 28. `lp3m2-028`

A social network needs to store people and the relationships between them as vertices and edges. Which API fits?

- **A.** Apache Gremlin
- **B.** Table (key-value)
- **C.** NoSQL (JSON)
- **D.** MongoDB (BSON)

<details><summary>💡 Hint</summary>

Vertices and edges describe one kind of database.

</details>

<details><summary>✅ Answer</summary>

**A.** Apache Gremlin

- A: Correct. Gremlin is designed for graph data with vertices and edges.
- B: Table is key-value.
- C: NoSQL stores JSON documents.
- D: MongoDB is document-based.

Graph → Gremlin.

📘 Source: [Identify Azure Cosmos DB APIs](https://learn.microsoft.com/en-us/training/modules/explore-non-relational-data-stores-azure/3-cosmos-db-apis)

</details>

## 29. `lp3m2-029`

A team has an Apache Cassandra workload and wants a fully managed cloud database with few code changes. Which API fits?

- **A.** Table
- **B.** Apache Cassandra
- **C.** Apache Gremlin
- **D.** NoSQL

<details><summary>💡 Hint</summary>

They want few code changes. Which API speaks the language the workload already uses?

</details>

<details><summary>✅ Answer</summary>

**B.** Apache Cassandra

- A: Table is for key-value.
- B: Correct. Cosmos DB for Apache Cassandra suits migrating Cassandra workloads.
- C: Gremlin is for graphs.
- D: NoSQL would need code changes.

Cassandra apps → Cassandra API.

📘 Source: [Identify Azure Cosmos DB APIs](https://learn.microsoft.com/en-us/training/modules/explore-non-relational-data-stores-azure/3-cosmos-db-apis)

</details>

## 30. `lp3m2-030`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Cosmos DB for NoSQL was previously called the SQL API. | ☐ |
| Cosmos DB for PostgreSQL is recommended for new projects. | ☐ |
| You choose the API when you create a Cosmos DB account. | ☐ |

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Cosmos DB for NoSQL was previously called the SQL API. | Yes | Learn says so. |
| Cosmos DB for PostgreSQL is recommended for new projects. | No | It's on a retirement path and not recommended for new projects. |
| You choose the API when you create a Cosmos DB account. | Yes | Learn says so. |

NoSQL = former SQL API; PostgreSQL offering retiring; API chosen at creation.

📘 Source: [Identify Azure Cosmos DB APIs](https://learn.microsoft.com/en-us/training/modules/explore-non-relational-data-stores-azure/3-cosmos-db-apis)

</details>

## 31. `lp3m2-031`

An Azure Table Storage app needs global distribution and automatic indexing, with minimal code changes. Which API fits?

- **A.** Cosmos DB for Table
- **B.** Apache Gremlin
- **C.** MongoDB (BSON)
- **D.** Apache Cassandra

<details><summary>💡 Hint</summary>

The app uses partition and row keys today. Which API keeps that style?

</details>

<details><summary>✅ Answer</summary>

**A.** Cosmos DB for Table

- A: Correct. Cosmos DB for Table uses the Table Storage programming model and adds global distribution and indexing.
- B: Gremlin is for graphs.
- C: MongoDB uses MQL.
- D: Cassandra uses CQL.

Table Storage apps → Cosmos DB for Table.

📘 Source: [Identify Azure Cosmos DB APIs](https://learn.microsoft.com/en-us/training/modules/explore-non-relational-data-stores-azure/3-cosmos-db-apis)

</details>

## 32. `lp3m2-032`

A team wants near-real-time analytics on its Cosmos DB for NoSQL data in Microsoft Fabric, without building ETL or consuming RUs. What does Learn describe?

- **A.** Fabric mirroring
- **B.** The Gremlin API
- **C.** Serverless throughput
- **D.** Azure Data Factory nightly copies

<details><summary>💡 Hint</summary>

Data is copied to Fabric continuously, without pipelines. What is the feature called?

</details>

<details><summary>✅ Answer</summary>

**A.** Fabric mirroring

- A: Correct. Fabric mirroring replicates operational data into Fabric with no ETL and no RU consumption.
- B: Gremlin is a graph API.
- C: Serverless is a throughput mode.
- D: Nightly copies are ETL and not near-real-time.

No-ETL analytics in Fabric → Fabric mirroring.

📘 Source: [Identify Azure Cosmos DB APIs](https://learn.microsoft.com/en-us/training/modules/explore-non-relational-data-stores-azure/3-cosmos-db-apis)

</details>

## 33. `lp3m2-033`

A company wants to migrate an existing MongoDB application and use the full set of MongoDB Query Language features. What does Microsoft recommend?

- **A.** Cosmos DB for Apache Gremlin
- **B.** Azure DocumentDB
- **C.** Cosmos DB for Table
- **D.** Azure Table Storage

<details><summary>✅ Answer</summary>

**B.** Azure DocumentDB

- A: Gremlin is for graphs.
- B: Correct. For migrating MongoDB apps or using full MQL, Microsoft recommends Azure DocumentDB.
- C: Table is key-value.
- D: Table Storage is key-value.

Full MQL migration → Azure DocumentDB.

📘 Source: [Identify Azure Cosmos DB APIs](https://learn.microsoft.com/en-us/training/modules/explore-non-relational-data-stores-azure/3-cosmos-db-apis)

</details>

## 34. `lp3m2-034`

Match each API to its query language or access style.

Choices: **SQL-like syntax** · **MQL** · **CQL** · **Gremlin traversals** · **PartitionKey + RowKey endpoint**

- Cosmos DB for NoSQL
- Cosmos DB for MongoDB
- Cosmos DB for Apache Cassandra
- Cosmos DB for Apache Gremlin
- Cosmos DB for Table

<details><summary>💡 Hint</summary>

Each API has its own style: SQL, Mongo, Cassandra, graph traversals, or two keys.

</details>

<details><summary>✅ Answer</summary>

- Cosmos DB for NoSQL → **SQL-like syntax**. NoSQL uses SQL-like queries over JSON.
- Cosmos DB for MongoDB → **MQL**. MongoDB uses MQL.
- Cosmos DB for Apache Cassandra → **CQL**. Cassandra uses CQL.
- Cosmos DB for Apache Gremlin → **Gremlin traversals**. Gremlin traverses graphs.
- Cosmos DB for Table → **PartitionKey + RowKey endpoint**. Table rows are fetched by PartitionKey and RowKey.

Each API keeps its familiar language.

📘 Source: [Identify Azure Cosmos DB APIs](https://learn.microsoft.com/en-us/training/modules/explore-non-relational-data-stores-azure/3-cosmos-db-apis)

</details>

## 35. `lp3m2-035`

Why does Cosmos DB offer several APIs? Which TWO reasons match Learn? (Select two.)

- **A.** Each API stores data in a completely separate database engine
- **B.** It forces all apps to use SQL
- **C.** Existing apps can move with minimal code changes
- **D.** Teams can use familiar tools and syntax

<details><summary>💡 Hint</summary>

Think of developers with skills they already have, and companies that are migrating.

</details>

<details><summary>✅ Answer</summary>

**C.** Existing apps can move with minimal code changes  
**D.** Teams can use familiar tools and syntax

- A: Internally, Cosmos DB stores data in its own format; the API is an abstraction layer.
- B: Each API keeps its own query style.
- C: Correct. Portability with minimal code changes is the main benefit.
- D: Correct. APIs let developers use familiar tools, libraries and syntax.

Familiar tools + portability.

📘 Source: [Identify Azure Cosmos DB APIs](https://learn.microsoft.com/en-us/training/modules/explore-non-relational-data-stores-azure/3-cosmos-db-apis)

</details>

## 36. `lp3m2-036`

A developer runs db.products.find({id: 123}) against Cosmos DB. Which API and storage format is this?

- **A.** MongoDB API, data stored as BSON
- **B.** NoSQL API, data stored as CSV
- **C.** Gremlin API, data stored as edges
- **D.** Cassandra API, data stored as XML

<details><summary>💡 Hint</summary>

Look at the call: db.collection.find(). Which database uses that syntax?

</details>

<details><summary>✅ Answer</summary>

**A.** MongoDB API, data stored as BSON

- A: Correct. MQL calls like db.products.find() use the MongoDB API, which stores BSON.
- B: NoSQL uses SQL-like queries over JSON.
- C: Gremlin uses traversals like g.V().
- D: Cassandra uses CQL.

MQL → MongoDB API → BSON.

📘 Source: [Identify Azure Cosmos DB APIs](https://learn.microsoft.com/en-us/training/modules/explore-non-relational-data-stores-azure/3-cosmos-db-apis)

</details>

## 37. `lp3m2-037`

Match each scenario to the best Cosmos DB API.

Choices: **NoSQL** · **MongoDB** · **Table** · **Apache Cassandra** · **Apache Gremlin**

- A new high-scale app wanting instant autoscale and automatic failover
- Fraud detection based on connections between accounts
- Employees table where rows can have different columns, queried with CQL
- Existing Table Storage app that needs global distribution
- Team with MongoDB driver expertise

<details><summary>💡 Hint</summary>

Find the clue in each scenario: existing code, data shape, or relationships.

</details>

<details><summary>✅ Answer</summary>

- A new high-scale app wanting instant autoscale and automatic failover → **NoSQL**. Microsoft recommends the native NoSQL API for this.
- Fraud detection based on connections between accounts → **Apache Gremlin**. Relationships matter → graph.
- Employees table where rows can have different columns, queried with CQL → **Apache Cassandra**. Column-family with CQL → Cassandra.
- Existing Table Storage app that needs global distribution → **Table**. Table API keeps the same model.
- Team with MongoDB driver expertise → **MongoDB**. MongoDB API works with MongoDB drivers.

Match the API to the data model and existing skills.

📘 Source: [Identify Azure Cosmos DB APIs](https://learn.microsoft.com/en-us/training/modules/explore-non-relational-data-stores-azure/3-cosmos-db-apis)

</details>

## 38. `lp3m2-038`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Internally, Cosmos DB stores data in its own format; the API is an abstraction layer. | ☐ |
| In Cassandra column-family tables, rows share one fixed set of columns. | ☐ |
| Gremlin represents entities as vertices and relationships as edges. | ☐ |
| Fabric mirroring consumes request units on the transactional workload. | ☐ |

<details><summary>💡 Hint</summary>

In a column-family database, rows may have different columns. Mirroring is separate from your app's workload.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Internally, Cosmos DB stores data in its own format; the API is an abstraction layer. | Yes | Learn says so. |
| In Cassandra column-family tables, rows share one fixed set of columns. | No | Rows don't have to contain the same columns. |
| Gremlin represents entities as vertices and relationships as edges. | Yes | Learn says so. |
| Fabric mirroring consumes request units on the transactional workload. | No | It runs analytics without consuming RUs or affecting the workload. |

Abstraction layer; flexible column families; vertices/edges; mirroring is RU-free.

📘 Source: [Identify Azure Cosmos DB APIs](https://learn.microsoft.com/en-us/training/modules/explore-non-relational-data-stores-azure/3-cosmos-db-apis)

</details>

## 39. `lp3m2-039`

A company is choosing a Cosmos DB API for a brand-new, high-scale app. Which TWO statements match Learn? (Select two.)

- **A.** NoSQL is recommended for high scale
- **B.** The PostgreSQL offering isn't for new projects
- **C.** MongoDB API is needed for SQL-like queries
- **D.** Graph APIs are best for shopping carts

<details><summary>✅ Answer</summary>

**A.** NoSQL is recommended for high scale  
**B.** The PostgreSQL offering isn't for new projects

- A: Correct. NoSQL is recommended for high-scale scenarios with 99.999% SLA, autoscale and failover.
- B: Correct. It's on a retirement path.
- C: SQL-like queries come from the NoSQL API.
- D: Shopping carts suit document or key-value models.

New high-scale app → NoSQL API; avoid the retiring PostgreSQL offering.

📘 Source: [Identify Azure Cosmos DB APIs](https://learn.microsoft.com/en-us/training/modules/explore-non-relational-data-stores-azure/3-cosmos-db-apis)

</details>

## 40. `lp3m2-040`

A manager asks what the main benefit is of Cosmos DB supporting multiple APIs. What does Learn say?

- **A.** Lower storage cost per GB
- **B.** Stronger consistency for every read
- **C.** Automatic conversion to SQL Server
- **D.** Portability with minimal code changes

<details><summary>💡 Hint</summary>

Think about moving an existing app into Cosmos DB. What stays mostly the same?

</details>

<details><summary>✅ Answer</summary>

**D.** Portability with minimal code changes

- A: Learn doesn't tie the APIs to storage cost.
- B: Consistency is set by consistency levels, not APIs.
- C: APIs don't convert data to SQL Server.
- D: Correct. The main benefit is portability: existing apps move with minimal code changes.

Main benefit of multiple APIs → portability.

📘 Source: [Identify Azure Cosmos DB APIs](https://learn.microsoft.com/en-us/training/modules/explore-non-relational-data-stores-azure/3-cosmos-db-apis)

</details>

---

Part of **DP-900 Prep**, a free course by Aryan Tripathi · [aryantripathi.dev/dp-900](https://aryantripathi.dev/dp-900) · Practice questions written from the public Microsoft Learn course DP-900T00. Not real exam questions. Not affiliated with Microsoft.
