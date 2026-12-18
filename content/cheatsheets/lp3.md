# LP3 cheat sheet: Explore non-relational data in Azure

> Skill area 3 (15–20% of the exam) · one page to review before the exam · full lessons in [content/lessons](../lessons/) · practise at [aryantripathi.dev/dp-900](https://aryantripathi.dev/dp-900/lp-3)

## Which one?

| You need… | Answer | Don't confuse with |
|---|---|---|
| VM disks, random read/write | Page blobs | Append blobs only add to the end |
| Rarely read, hours of delay OK, cheapest | Archive tier | Cold = rare but fast retrieval |
| Folder ACLs on a lake | Data Lake Storage Gen2 (hierarchical namespace) | Upgrade is one-way |
| One lake for the whole Fabric tenant | OneLake | Built on ADLS Gen2 |
| Cloud SMB/NFS shares | Azure Files | NFS: Linux, SSD tier |
| Key/value by PartitionKey + RowKey | Azure Table Storage | Cosmos DB for Table adds global distribution |
| Set partition key, throughput, TTL | Cosmos DB container | Account holds databases |
| Most widely used consistency | Session | Strong = latest write every read |
| Pay per RU, intermittent traffic, one region | Serverless | Multi-region needs provisioned |
| Native JSON + SQL-like queries | Cosmos DB for NoSQL | Formerly the SQL API |
| Graph: vertices and edges | Cosmos DB for Apache Gremlin | Cassandra = column-family |

## Must remember

### M1: Explore Azure Storage for nonrelational data

- Page blobs back **VM disks**. Append blobs can't update existing blocks.
- Minimum days: Cool **30**, Cold **90**, Archive **180**. Archive reads can take up to **15 hours**.
- Default virtual folders are **just name prefixes**: no folder-level permissions.
- ADLS Gen2 = Blob Storage + **hierarchical namespace**.
- Upgrade to a hierarchical namespace is **one-way**.
- ACLs give **file- and folder-level** permissions, separate from RBAC.
- One OneLake **per tenant**, created **automatically**.
- Tables: **Delta Parquet or Iceberg** (open formats).
- Same data across engines **without copies**.
- NFS shares: **Linux only**, **SSD tier**, VNet endpoint.
- Max single file **4 TiB**; 2,000 concurrent handles per file/directory.
- Azure File Sync syncs **local cached copies** with Azure Files.
- Key = **partition key + row key**.
- Table storage is **semi-structured** and **denormalized**; no foreign keys or views.
- Cosmos DB for Table adds **global distribution** and **automatic secondary indexes**.

Lesson: [lp3m1](../lessons/lp3m1.md) · Practice: [lp3m1](../../practice/lp3m1.md)

### M2: Explore fundamentals of Azure Cosmos DB

- Partition key, throughput, indexing policy and TTL are set on the **container**.
- Each logical partition: up to **20 GB**. Pick a key with **many distinct values**.
- Complex joins → **Azure SQL Database**; large-scale analytics → **Fabric**.
- Most widely used level: **Session**.
- Serverless = **one region only**; multi-region needs provisioned throughput.
- 1 RU ≈ a **1-KB point read** by ID and partition key.
- NoSQL API was formerly the **SQL API**; it's the **native** API.
- Migrating a MongoDB app with full MQL → Microsoft recommends **Azure DocumentDB**.
- Cosmos DB for **PostgreSQL** is on a **retirement path**.

Lesson: [lp3m2](../lessons/lp3m2.md) · Practice: [lp3m2](../../practice/lp3m2.md)

---

Part of **DP-900 Prep**, a free course by Aryan Tripathi · [aryantripathi.dev/dp-900](https://aryantripathi.dev/dp-900) · Written from the public Microsoft Learn course DP-900T00. Not affiliated with Microsoft.
