# LP1 cheat sheet: Explore core data concepts

> Skill area 1 (25–30% of the exam) · one page to review before the exam · full lessons in [content/lessons](../lessons/) · practise at [aryantripathi.dev/dp-900](https://aryantripathi.dev/dp-900/lp-1)

## Which one?

| You need… | Answer | Don't confuse with |
|---|---|---|
| Same fields for every record, rows and columns | Structured data | Varying fields → semi-structured |
| JSON where records have different fields | Semi-structured data | JSON is one format, not the definition |
| Images, audio, video, documents | Unstructured data (BLOBs) | Not semi-structured |
| Columnar file format for lakes | Parquet | Avro is row-based with a JSON header |
| ACID + versioning on lake files | Delta Lake | Parquet alone has no transaction log |
| All-or-nothing transaction | Atomicity | Isolation = concurrent transactions don't interfere |
| Committed data survives a restart | Durability | Consistency = valid state to valid state |
| Load first, transform later | ELT | ETL transforms before loading |
| Raw / cleansed / business-ready | Bronze / Silver / Gold | Medallion layers |
| Backups, restores, permissions | Database administrator | Pipelines → data engineer |
| Pipelines and data cleansing | Data engineer | Reports → data analyst |

## Must remember

### M1: Explore core data concepts

- JSON is **one** format for semi-structured data, not the definition of it.
- Structured = **fixed schema**. If records can have different fields, it's semi-structured.
- Vector data (embeddings) is **numerical**, used for **semantic similarity** in AI apps.
- **Parquet = columnar**. **Avro = row-based**. Don't swap them.
- Avro's header is **JSON**; its data is **binary**.
- Delta Lake = **Parquet + transaction log** → ACID and versioning.
- A document database is a **specific form of key-value** database.
- “NoSQL” doesn't mean “no SQL at all”: some support a SQL variant.
- Normalization means storing a customer's details **once**, referenced by key.
- **Isolation** is about **concurrent** transactions. **Atomicity** is about **all-or-nothing**.
- **Durability** = survives a restart after commit.
- OLTP is optimized for **reads and writes** (CRUD), not read-only analytics.
- **ETL** transforms before loading; **ELT** loads first, transforms afterward (common in lakehouses).
- Semantic model = OLAP model = (historically) cube.
- Watch the wording: the LP1 unit on analytics describes the OLAP model as **pre-aggregated** (the classic cube idea). The LP4 units add that today's Power BI/Fabric semantic models compute DAX aggregations **at query time**. Both are in Learn; questions here use the OLAP wording.
- Lakehouse tables may be **denormalized** (some duplication) to speed up queries.
- Fabric is **SaaS**. Databricks uses **Delta Lake** by default.
- Purview is about **governance**, not running pipelines or reports.
- Bronze = raw **as-is**; don't clean data in Bronze.

Lesson: [lp1m1](../lessons/lp1m1.md) · Practice: [lp1m1](../../practice/lp1m1.md)

### M2: Explore data roles and services

- Backups, restores and permissions → **DBA**. Pipelines and data cleansing → **data engineer**.
- Reports and visualizations → **data analyst**.
- LLM-powered features with Microsoft Foundry → **AI engineer**.
- Most control and most work → **SQL on a VM**. Least work → **Azure SQL Database**.
- **LAMP** → MySQL. **Custom data types / relational-object** → PostgreSQL.
- Cosmos DB is **NoSQL** with multiple APIs; Azure SQL is relational.
- Fabric is **SaaS** on **OneLake**; no servers or clusters to manage.
- Logs and IoT telemetry with timestamps → **Azure Data Explorer**.
- Lineage and a data map → **Purview**. Pipelines → **Data Factory**.

Lesson: [lp1m2](../lessons/lp1m2.md) · Practice: [lp1m2](../../practice/lp1m2.md)

---

Part of **DP-900 Prep**, a free course by Aryan Tripathi · [aryantripathi.dev/dp-900](https://aryantripathi.dev/dp-900) · Written from the public Microsoft Learn course DP-900T00. Not affiliated with Microsoft.
