# LP3 · M2: Explore fundamentals of Azure Cosmos DB

> **Learning path 3:** Explore non-relational data in Azure · **Skill area 3:** Describe considerations for working with non-relational data on Azure (15–20%) · about 32 min on Microsoft Learn  
> Study it interactively at [aryantripathi.dev/dp-900](https://aryantripathi.dev/dp-900/lp-3/explore-non-relational-data-stores-azure)

Azure Cosmos DB is Microsoft's global NoSQL database. You'll learn how it's organized, why the partition key matters, how it copies data around the world, and which API to choose.

**In this lesson**

1. [Describe Azure Cosmos DB](#describe-azure-cosmos-db)
2. [Identify Azure Cosmos DB APIs](#identify-azure-cosmos-db-apis)

## Describe Azure Cosmos DB

📘 Microsoft Learn: [Describe Azure Cosmos DB](https://learn.microsoft.com/en-us/training/modules/explore-non-relational-data-stores-azure/2-describe-azure-cosmos-db)

### Cosmos DB: what it is, resource hierarchy, partition keys and indexing

Cosmos DB is a **global, flexible filing system**. An **account** is the building, **databases** are floors, **containers** are the cabinets you size and label, and **items** are the papers. The **partition key** decides which drawer each paper goes in, so pick one that spreads papers evenly.

<!-- widget: PartitionKey -->

```mermaid
---
title: From account to item
---
flowchart LR
    A["Account"] --> D["Database"]
    D --> C["Container<br/>partition key, throughput,<br/>indexing, TTL"]
    C --> P1["Logical partition<br/>up to 20 GB"]
    C --> P2["Another logical partition"]
    P1 --> I["Items<br/>JSON, any shape,<br/>all properties indexed"]
    A -.->|"replicated to"| R["Azure regions<br/>you choose"]
```

**Key facts**

- Azure Cosmos DB is a **fully managed NoSQL** database: **PaaS**. Microsoft handles provisioning, patching, updates and backups.
- It's **schema-agnostic**: items in the same container don't need the same structure.
- Hierarchy: **Account** (top-level resource; unlimited data and throughput) → **Database** (logical namespace for containers) → **Container** (primary unit of **storage and scaling**) → **Items** (documents, rows, nodes or edges, depending on the API).
- At the **container** level you configure the **partition key**, **throughput**, **indexing policy** and optional **time-to-live (TTL)**.
- The **partition key** distributes data across **logical partitions**, each holding up to **20 GB**. Choose one with **many distinct values** and an **even spread** of data.
- Cosmos DB **automatically indexes all item properties** by default; no upfront schema or manual index management.
- Good fits: **IoT and telemetry**, **gaming** (profiles, leaderboards), **retail** (catalogs, carts, orders), **web and mobile** apps.
- Not a good fit: apps needing **complex multi-table joins** (use **Azure SQL Database**) or **large-scale analytics** (use **Microsoft Fabric**).

| Level | What it is | Configured here |
|---|---|---|
| Account | Top-level Azure resource | Regions, API choice |
| Database | Logical namespace for containers | Optional shared throughput |
| Container | Unit of storage and scaling | Partition key, throughput, indexing policy, TTL |
| Item | An individual entity | Document, row, node or edge depending on API |

> [!WARNING]
> **Exam traps**
>
> - Partition key, throughput, indexing policy and TTL are set on the **container**.
> - Each logical partition: up to **20 GB**. Pick a key with **many distinct values**.
> - Complex joins → **Azure SQL Database**; large-scale analytics → **Fabric**.

### Cosmos DB: global distribution, consistency and throughput (RU/s)

Cosmos DB keeps **copies of your data in many regions**, so users read (and can write) nearby. You choose **how fresh** every copy must be (consistency) and **how much capacity** you pay for (request units).

**Key facts**

- Add **Azure regions** to an account at any time; data is **replicated automatically**. Users read from the **nearest replica**; with **multi-region writes** they also write locally.
- Multi-region-write accounts: **99.999% availability SLA**. Reads and writes complete in **under 10 ms at the 99th percentile**; typical averages ~**4 ms reads**, ~**5 ms writes**.
- Five consistency levels: **Strong** (every read sees the latest write), **Bounded staleness** (lag by a configurable time or version count), **Session** (guaranteed within a client session; **most widely used**), **Consistent prefix** (never out-of-order, may be stale), **Eventual** (weakest, highest availability).
- Capacity is measured in **Request Units per second (RU/s)**. One RU ≈ reading a **1-KB item by ID and partition key**. Every operation consumes RUs.
- **Dedicated**: throughput reserved for **one container**. **Shared**: set at the **database** and shared across up to **25 containers**. **Serverless**: pay per RU consumed; for **intermittent, unpredictable** traffic.
- **Serverless accounts are limited to one region**; use provisioned throughput for multi-region.
- **Autoscale**: set a **maximum RU/s** and capacity adjusts within that range.

| Consistency level | Guarantee |
|---|---|
| Strong | Every read reflects the most recent write |
| Bounded staleness | Reads lag by a configurable time or version count |
| Session | Consistent within a client session (most widely used) |
| Consistent prefix | No out-of-order writes, but may be stale |
| Eventual | Converges over time; weakest, highest availability |

> [!WARNING]
> **Exam traps**
>
> - Most widely used level: **Session**.
> - Serverless = **one region only**; multi-region needs provisioned throughput.
> - 1 RU ≈ a **1-KB point read** by ID and partition key.

## Identify Azure Cosmos DB APIs

📘 Microsoft Learn: [Identify Azure Cosmos DB APIs](https://learn.microsoft.com/en-us/training/modules/explore-non-relational-data-stores-azure/3-cosmos-db-apis)

Cosmos DB speaks **several database languages**. Pick the one your team already knows: **NoSQL** (its own JSON + SQL-like), **MongoDB**, **Table**, **Cassandra** or **Gremlin**, and your existing app can talk to it with few changes.

```mermaid
---
title: Which Cosmos DB API?
---
flowchart TD
    Q{"What does the app<br/>use today?"}
    Q -->|"New app, JSON documents,<br/>SQL-like queries"| N["API for NoSQL"]
    Q -->|"MongoDB drivers<br/>and tools"| M["API for MongoDB"]
    Q -->|"Azure Table Storage,<br/>key-value"| T["API for Table"]
    Q -->|"Cassandra, CQL,<br/>column family"| C["API for Apache Cassandra"]
    Q -->|"A graph of nodes<br/>and edges"| G["API for Apache Gremlin"]
```

**Key facts**

- Cosmos DB exposes multiple **wire-protocol-compatible APIs**; you choose one when creating the account. Internally it uses its own format; the API is an **abstraction layer**.
- Main benefit: **portability**. MongoDB or Cassandra apps can point at Cosmos DB with **minimal code changes** and gain global distribution, managed throughput and SLAs.
- Five APIs: **NoSQL, MongoDB, Table, Apache Cassandra, Apache Gremlin**. **Azure Cosmos DB for PostgreSQL** is a separate offering on a **retirement path**, not recommended for new projects.
- **NoSQL** (formerly **SQL API**): the **native** API; **JSON documents** with **SQL-like** queries. Recommended for high scale with **99.999% SLA, instant autoscale, automatic failover**. Supports **Fabric mirroring**: near-real-time analytics in Fabric with no ETL and no RU cost.
- **MongoDB**: compatible with MongoDB drivers; data stored as **BSON**; queries use **MQL**, such as db.products.find({id: 123}). For migrating an existing MongoDB app or full MQL, Microsoft recommends **Azure DocumentDB**.
- **Table**: key-value tables with the **Azure Table Storage** programming model; rows identified by **PartitionKey + RowKey**; adds scalability, global distribution and automatic indexing.
- **Apache Cassandra**: **column-family** model where rows can have different columns; queries use **CQL** (SQL-like).
- **Apache Gremlin**: **graph** data: **vertices** (nodes) and **edges** (relationships); for social networks, recommendations, fraud detection, hierarchies. Queries like g.V().hasLabel('employee').

| API | Data model | Query language |
|---|---|---|
| NoSQL (native) | JSON documents | SQL-like |
| MongoDB | BSON documents | MongoDB Query Language (MQL) |
| Table | Key-value tables | Table Storage model (PartitionKey/RowKey) |
| Apache Cassandra | Column-family | CQL (SQL-like) |
| Apache Gremlin | Graph: vertices and edges | Gremlin traversals |

> [!WARNING]
> **Exam traps**
>
> - NoSQL API was formerly the **SQL API**; it's the **native** API.
> - Migrating a MongoDB app with full MQL → Microsoft recommends **Azure DocumentDB**.
> - Cosmos DB for **PostgreSQL** is on a **retirement path**.

## Check yourself

- **Practice questions:** [lp3m2 on GitHub](../../practice/lp3m2.md), or [on the site](https://aryantripathi.dev/dp-900/lp-3/explore-non-relational-data-stores-azure/practice) with hints and saved progress
- **Cheat sheet:** [Learning path 3](../cheatsheets/lp3.md)
- **Microsoft Learn exercise:** [Explore Azure Cosmos DB](https://learn.microsoft.com/en-us/training/modules/explore-non-relational-data-stores-azure/4-exercise-explore-cosmos-db)
- **Hands-on lab:** [lp3-auction-cosmos](../../labs/lp3-auction-cosmos/README.md)

---

Part of **DP-900 Prep**, a free course by Aryan Tripathi · [aryantripathi.dev/dp-900](https://aryantripathi.dev/dp-900) · Written from the public Microsoft Learn course DP-900T00. Not affiliated with Microsoft.
