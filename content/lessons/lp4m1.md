# LP4 · M1: Explore fundamentals of large-scale analytics

> **Learning path 4:** Explore data analytics in Azure · **Skill area 4:** Describe an analytics workload on Azure (25–30%) · about 51 min on Microsoft Learn  
> Study it interactively at [aryantripathi.dev/dp-900](https://aryantripathi.dev/dp-900/lp-4/examine-components-of-modern-data-warehouse)

Analytics at scale follows one pattern: bring data in, store it for analysis, model it, show it. You'll learn the pattern and where Microsoft Fabric and Azure Databricks fit in it.

**In this lesson**

1. [Describe data warehousing architecture](#describe-data-warehousing-architecture)
2. [Explore data ingestion pipelines](#explore-data-ingestion-pipelines)
3. [Explore analytical data stores](#explore-analytical-data-stores)

## Describe data warehousing architecture

📘 Microsoft Learn: [Describe data warehousing architecture](https://learn.microsoft.com/en-us/training/modules/examine-components-of-modern-data-warehouse/2-describe-warehousing)

Large-scale analytics is a **production line**: bring data in (ingest), keep it in a **store**, shape it into a **model** that's easy to report on, then **show** it. Fabric puts the whole line in **one SaaS building**; Databricks gives a **Spark-powered workshop** you code in.

```mermaid
---
title: The analytics production line
---
flowchart LR
    S["Sources<br/>databases, files,<br/>streams"] --> I["Ingest and process<br/>ETL or ELT"]
    I --> A["Analytical store<br/>lake, warehouse<br/>or lakehouse"]
    A --> M["Semantic model<br/>tables, relationships,<br/>measures"]
    M --> V["Visualize<br/>reports and dashboards"]
```

**Key facts**

- Common elements: **data ingestion and processing** (ETL or ELT, batch and real-time, often on **distributed multi-node clusters**), an **analytical data store** (warehouse, lake or lakehouse), an **analytical data model**, and **data visualization**.
- Historically, models were **cubes** with pre-aggregated values (SQL Server Analysis Services Multidimensional). Today the preferred approach is a **semantic model**: the tabular model behind **Power BI and Fabric**, with tables, relationships, hierarchies and **DAX** measures computed **at query time**.
- In Fabric, semantic models can use **Direct Lake** mode to load data directly from **Delta tables in OneLake**, without importing a separate copy.
- Visualizations show **trends, comparisons and KPIs**; non-technical users can do **self-service** analysis.
- **AI-assisted analytics**: **Copilot in Fabric and Power BI** generates DAX and SQL, summarizes reports and answers questions. **Genie** in Azure Databricks answers natural-language questions over **Unity Catalog** data by generating and running SQL.
- **Microsoft Fabric**: one SaaS workspace on **OneLake**, using **Delta Lake**. Components: **Lakehouse** (lake storage + SQL analytics endpoint), **Warehouse** (managed relational warehouse, **T-SQL**, strong schema enforcement), **Data Factory** (pipelines, low-code transformations), **Power BI**.
- **Azure Databricks**: built on **Apache Spark**, runs inside your Azure subscription, native **Delta Lake**. Components: **Databricks Lakehouse**, **Databricks SQL** (SQL warehouses: serverless, pro or classic), **Notebooks** (Python, SQL, Scala, R), **Unity Catalog** (governance, access control, lineage, discovery), **Genie**.

| Layer | Microsoft Fabric | Azure Databricks |
|---|---|---|
| Storage | OneLake (Delta Lake) | Databricks Lakehouse (Delta Lake) |
| SQL analytics | Warehouse (T-SQL), Lakehouse SQL analytics endpoint | Databricks SQL warehouses |
| Engineering | Data Factory pipelines, notebooks | Notebooks, Lakeflow pipelines |
| Governance | Built-in governance | Unity Catalog |
| AI assistance | Copilot | Genie |

> [!WARNING]
> **Exam traps**
>
> - Semantic models compute aggregations **at query time**; cubes pre-aggregated them.
> - **Direct Lake** reads Delta tables in OneLake **without importing a copy**.
> - **Unity Catalog** = Databricks governance; **Genie** = Databricks natural-language Q&A.

## Explore data ingestion pipelines

📘 Microsoft Learn: [Explore data ingestion pipelines](https://learn.microsoft.com/en-us/training/modules/examine-components-of-modern-data-warehouse/3-data-ingestion-pipelines)

Getting data into the lake has **many doors**. **Pipelines** are delivery trucks on a schedule. **Dataflows** are a visual sorting table. A **shortcut** is a **signpost** to data that stays where it is. **Mirroring** is a **live copy**. **Eventstream** is a **conveyor belt** for live events. **Notebooks** are for when you need to hand-craft it.

```mermaid
---
title: Which way in?
---
flowchart TD
    Q{"What does the<br/>source need?"}
    Q -->|"Several steps in order,<br/>on a schedule"| P["Pipeline"]
    Q -->|"Low-code cleaning<br/>with Power Query"| F["Dataflow Gen2"]
    Q -->|"Data must stay<br/>where it is"| S["OneLake shortcut"]
    Q -->|"A live copy of an<br/>external database"| M["Mirroring"]
    Q -->|"Events, as they happen"| E["Eventstream"]
    Q -->|"Your own code"| N["Spark notebook"]
```

**Key facts**

- **Fabric Data Factory** is the recommended start for pipeline-based ingestion: **Pipelines** (orchestrate multi-step movement and transformation, in sequence or parallel) and **Dataflows Gen2** (low-code, visual, reusable transformations using **Power Query**).
- Pipelines are made of **activities** and use **connections**: load data, run stored procedures, invoke notebooks, apply custom logic; save output to a **Lakehouse, Warehouse** or other destination.
- **OneLake shortcuts**: a **live reference** to external storage (ADLS Gen2, **Amazon S3**, **Google Cloud Storage**, other OneLake locations). **No movement, no duplication**; useful when data must stay put for compliance or cost.
- **Mirroring**: continuously replicates an external database (**Azure SQL Database, Snowflake, Cosmos DB** and others) into OneLake in **near-real-time**, with no pipeline authoring; queryable through an automatic **SQL analytics endpoint**.
- **Eventstream**: real-time ingestion from **Event Hubs, Kafka, IoT Hub** and custom endpoints; routes, filters and transforms events into a Lakehouse or an **Eventhouse** (KQL databases).
- **Fabric Notebooks** (Spark): code-first ingestion with PySpark, Python, Scala, R or SQL when **no built-in connector exists** or custom logic is needed; run interactively or scheduled.
- **Azure Data Factory**: the standalone service for pipelines **outside Fabric**, such as loading Azure SQL Database or reaching **on-premises** sources in hybrid setups; uses **linked services** instead of Fabric connections.
- **Azure Databricks**: **Lakeflow pipelines** (declarative, incremental pipelines on Delta Lake; Databricks handles ordering and dependencies) and **Notebooks** for ad-hoc ingestion, schedulable as jobs.

| Need | Tool |
|---|---|
| Scheduled, multi-step movement and transformation | Fabric Data Factory pipelines |
| Low-code visual transformations with Power Query | Dataflows Gen2 |
| Query data in S3 or ADLS without copying it | OneLake shortcut |
| Continuously replicate an operational database into OneLake | Mirroring |
| Ingest live events from Event Hubs, Kafka or IoT Hub | Eventstream |
| Custom code when no connector exists | Fabric or Databricks notebooks |
| Pipelines outside Fabric, hybrid on-premises sources | Azure Data Factory |
| Declarative incremental pipelines on Delta Lake | Lakeflow pipelines |

> [!WARNING]
> **Exam traps**
>
> - Shortcut = **no copy**; mirroring = **continuous replica**.
> - Dataflows Gen2 use **Power Query**, low-code.
> - Azure Data Factory uses **linked services**; Fabric uses **connections**.

## Explore analytical data stores

📘 Microsoft Learn: [Explore analytical data stores](https://learn.microsoft.com/en-us/training/modules/examine-components-of-modern-data-warehouse/4-analytical-data-stores)

A **data warehouse** is a **tidy library**: every book catalogued in fixed sections (tables). A **data lake** is a **giant storeroom** of any files, sorted when you read them. A **lakehouse** is the storeroom with a **library catalogue** (Delta Lake + SQL endpoint) added on top.

```mermaid
---
title: Lake, warehouse or lakehouse?
---
flowchart TD
    Q{"What do you store,<br/>and who queries it?"}
    Q -->|"Files of any type,<br/>schema when read"| L["Data lake"]
    Q -->|"Clean relational tables,<br/>schema when written"| W["Data warehouse<br/>star schema"]
    Q -->|"Files in a lake,<br/>queried as SQL tables"| H["Lakehouse<br/>Delta Lake tables"]
    W --> F["Fact table<br/>numbers, events"]
    W --> D["Dimension tables<br/>who, what, when, where"]
```

**Key facts**

- A **data warehouse** is a **relational** database with a schema optimized for **analytics**, not transactions.
- Numeric values go in central **fact tables**, related to **dimension tables** for aggregating (customer, product, store, time). This is a **star schema**; adding tables for dimension hierarchies (product → category) makes a **snowflake schema**.
- Choose a warehouse when transactional data fits a **structured schema** and you want to query with **SQL**.
- A **data lake** is a **file store** on a distributed file system; engines like **Apache Spark** process queries. It often uses **schema-on-read**, applying schemas when data is read, not when stored. Supports structured, semi-structured and unstructured data.
- A **data lakehouse** stores raw files in a lake and exposes them as tables through a **SQL analytics endpoint**. Enabled by **Delta Lake**: tables with **schema enforcement**, **transactional consistency**, batch and streaming sources, and a SQL API.
- In Fabric, **all lakehouse data is in OneLake**; creating a Lakehouse creates a **SQL analytics endpoint automatically**; Warehouse data also lives in OneLake.
- **Fabric Lakehouse**: Delta on OneLake, notebooks and Spark; right for **mixed or semi-structured data** and **ML**. **Fabric Warehouse**: T-SQL, right for **structured data**, SQL teams, **strong schema enforcement** and **many concurrent users**.
- **Azure Databricks**: Spark, Delta Lake (transactions, schema enforcement, versioning), and a **Databricks SQL Warehouse** for BI and concurrent queries. Solutions can combine both services.

| Store | Schema | Best for |
|---|---|---|
| Data warehouse | Relational, star or snowflake schema | Structured data queried with SQL |
| Data lake | Schema-on-read files | Any data, without schema enforcement on write |
| Data lakehouse | Delta Lake tables over lake files | Lake flexibility + SQL and transactions |
| Fabric Warehouse | T-SQL, strong schema enforcement | Structured data, many concurrent SQL users |
| Fabric Lakehouse | Delta on OneLake, Spark + SQL endpoint | Mixed or semi-structured data, ML |

> [!WARNING]
> **Exam traps**
>
> - Star schema = facts + dimensions; snowflake = **extra tables for dimension hierarchies**.
> - Lake = **schema-on-read**; warehouse enforces schema on write.
> - Fabric Lakehouse creates a **SQL analytics endpoint automatically**.

## Check yourself

- **Practice questions:** [lp4m1 on GitHub](../../practice/lp4m1.md), or [on the site](https://aryantripathi.dev/dp-900/lp-4/examine-components-of-modern-data-warehouse/practice) with hints and saved progress
- **Cheat sheet:** [Learning path 4](../cheatsheets/lp4.md)
- **Microsoft Learn exercise:** [Explore data analytics in Microsoft Fabric](https://learn.microsoft.com/en-us/training/modules/examine-components-of-modern-data-warehouse/5-exercise-data-analytics-fabric)
- **Hands-on lab:** [lp4-star-and-stream](../../labs/lp4-star-and-stream/README.md)

---

Part of **DP-900 Prep**, a free course by Aryan Tripathi · [aryantripathi.dev/dp-900](https://aryantripathi.dev/dp-900) · Written from the public Microsoft Learn course DP-900T00. Not affiliated with Microsoft.
