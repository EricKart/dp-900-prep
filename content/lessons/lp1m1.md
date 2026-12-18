# LP1 · M1: Explore core data concepts

> **Learning path 1:** Explore core data concepts · **Skill area 1:** Describe core data concepts (25–30%) · about 28 min on Microsoft Learn  
> Study it interactively at [aryantripathi.dev/dp-900](https://aryantripathi.dev/dp-900/lp-1/explore-core-data-concepts)

Data comes in a few shapes, sits in a few kinds of stores, and is used in two very different ways: running the business and understanding it. This module gives you that vocabulary, and the rest of DP-900 depends on it.

**In this lesson**

1. [Identify data formats](#identify-data-formats)
2. [Explore file storage](#explore-file-storage)
3. [Explore databases](#explore-databases)
4. [Explore transactional data processing](#explore-transactional-data-processing)
5. [Explore analytical data processing](#explore-analytical-data-processing)

## Identify data formats

📘 Microsoft Learn: [Identify data formats](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/2-data-formats)

Think of a **spreadsheet** (structured: every row has the same columns), a **stack of forms where people filled in different extra boxes** (semi-structured), and a **box of photos and voice notes** (unstructured).

```mermaid
---
title: What shape is the data?
---
flowchart TD
    Q{"Does it follow<br/>a fixed schema?"}
    Q -->|"Yes, same fields<br/>in every row"| S["Structured<br/>tables, rows, columns"]
    Q -->|"Partly, fields can<br/>vary per item"| J["Semi-structured<br/>JSON documents"]
    Q -->|"No"| U["Unstructured<br/>images, video, audio,<br/>free text"]
```

**Key facts**

- **Data** is a collection of facts (numbers, descriptions, observations) used to record information. Data often represents **entities** (customers, products, orders), and each entity has **attributes** (name, address, phone).
- **Structured data** adheres to a **fixed schema**: all data has the same fields. Most commonly it's **tabular**: rows for each instance of an entity and columns for attributes. It's often stored in a database where tables reference one another with **key values** (a relational model).
- **Semi-structured data** has **some structure but allows variation** between instances. Example: most customers have an email, some have several, some have none. **JSON** is one common format.
- **Unstructured data** has no specific structure: **documents, images, audio, video and binary files**.
- **Vector data (embeddings)** is a **numerical representation** of content such as text or images. AI applications use it to find **semantically similar** content.
- Two broad categories of data store: **file stores** and **databases**.

| Type | Schema | Examples |
|---|---|---|
| Structured | Fixed schema, same fields for every record | Tables of customers and products |
| Semi-structured | Some structure, fields can vary per record | JSON customer documents |
| Unstructured | No specific structure | Documents, images, audio, video, binary files |
| Vector (embeddings) | Numbers representing content | Used by AI to find semantically similar content |

> [!WARNING]
> **Exam traps**
>
> - JSON is **one** format for semi-structured data, not the definition of it.
> - Structured = **fixed schema**. If records can have different fields, it's semi-structured.
> - Vector data (embeddings) is **numerical**, used for **semantic similarity** in AI apps.

## Explore file storage

📘 Microsoft Learn: [Explore file storage](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/3-file-storage)

File formats are like **packing styles**. CSV is a **simple list anyone can read**. JSON is a **nested folder of labels**. Parquet stores **each column together** so analytics can grab just what it needs. Avro packs **rows** tightly with a label on the box.

```mermaid
---
title: Which file format?
---
flowchart TD
    Q{"What matters most?"}
    Q -->|"People and any tool<br/>can read it"| T["Delimited text<br/>CSV, TSV"]
    Q -->|"Nested fields that vary"| J["JSON"]
    Q -->|"Images, video, documents"| B["BLOB<br/>binary large object"]
    Q -->|"Writing whole records,<br/>row by row"| A["Avro<br/>row-based"]
    Q -->|"Analytics that read<br/>a few columns"| P["Parquet<br/>column-based"]
    P -->|"add a transaction log"| D["Delta Lake<br/>ACID on files"]
```

**Key facts**

- The file format depends on: the **type of data** (structured, semi-structured, unstructured), the **applications and services** that read, write and process it, and whether files must be **human-readable** or **optimized** for storage and processing.
- **Delimited text**: fields separated by delimiters, rows by terminators. **CSV** is the most common; also **TSV**, space-delimited and **fixed-width**. Good for structured data read by **many applications**, in a **human-readable** format.
- **JSON**: a hierarchical document schema of objects with attributes; attributes can be objects or collections. Good for **structured and semi-structured** data. Objects use braces {..}, collections square brackets [..].
- **XML**: human-readable, tags in angle brackets. Popular in the 1990s and 2000s, **largely superseded by the less verbose JSON**.
- **BLOB (Binary Large Object)**: raw binary that applications must interpret, typically **images, video, audio and application-specific documents**.
- **Parquet**: a **columnar** Apache format widely used in data lakes and lakehouses. Row groups hold column chunks; metadata lets apps find the right chunk. Efficient for **nested data**, with efficient **compression and encoding**.
- **Avro**: a **row-based** Apache format. A **JSON header** describes the structure; data is stored as binary blocks. Good for **compression** and minimizing **storage and network bandwidth**.
- **Delta Lake**: an open-source format that **builds on Parquet** by adding a **transaction log**, enabling **ACID transactions, data versioning and reliable updates** on files in a data lake.

| Format | Layout | Best for |
|---|---|---|
| CSV / TSV / fixed-width | Delimited or fixed text | Structured data, human-readable, widely supported |
| JSON | Hierarchical documents | Structured and semi-structured data |
| XML | Tagged elements | Legacy systems (largely replaced by JSON) |
| BLOB | Raw binary | Images, video, audio, app documents |
| Parquet | Columnar, row groups | Analytics in data lakes and lakehouses |
| Avro | Row-based, JSON header + binary | Compression, low storage and bandwidth |
| Delta Lake | Parquet + transaction log | ACID, versioning, reliable updates on a lake |

> [!WARNING]
> **Exam traps**
>
> - **Parquet = columnar**. **Avro = row-based**. Don't swap them.
> - Avro's header is **JSON**; its data is **binary**.
> - Delta Lake = **Parquet + transaction log** → ACID and versioning.

## Explore databases

📘 Microsoft Learn: [Explore databases](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/4-databases)

A relational database is a **set of linked spreadsheets** with strict columns. Non-relational databases are **other filing systems**: labelled lockers (key-value), folders of documents, wide filing cabinets with drawer groups (column family), and a **map of connections** (graph).

```mermaid
---
title: Four kinds of non-relational database
---
flowchart TD
    Q{"How is the data<br/>looked up?"}
    Q -->|"Tables linked by keys,<br/>queried with SQL"| R["Relational database"]
    Q -->|"One key, one value"| K["Key-value"]
    Q -->|"One key, one<br/>JSON document"| D["Document"]
    Q -->|"Rows with columns<br/>grouped in families"| C["Column family"]
    Q -->|"Things and the<br/>links between them"| G["Graph<br/>nodes and edges"]
```

**Key facts**

- A **database** is a central system in which data can be stored and queried, usually a dedicated system for managing data **records** rather than files.
- **Relational databases** store structured data in **tables** representing entities. Each instance has a **primary key**; keys are used to **reference** the entity in other tables.
- Using keys enables **normalization**: in part, eliminating duplicate values so a customer's details are stored **once**, not for every order.
- Tables are managed and queried using **SQL**, based on an **ANSI standard**, so it's similar across database systems.
- **Non-relational databases** don't apply a relational schema. They're often called **NoSQL**, even though some support a variant of SQL.
- **Key-value**: each record is a unique key and a value in any format.
- **Document**: a form of key-value where the value is a **JSON document** the system can parse and query.
- **Column family**: rows and columns, with columns divided into **column families** of related columns.
- **Graph**: entities as **nodes** with **links** defining relationships.

| NoSQL type | Stores | Example use |
|---|---|---|
| Key-value | Unique key + value in any format | Look up a session by its ID |
| Document | Key + JSON document | Product catalog with varying attributes |
| Column family | Rows with grouped columns | Related column groups such as address details |
| Graph | Nodes and links | Who reports to whom; social connections |

> [!WARNING]
> **Exam traps**
>
> - A document database is a **specific form of key-value** database.
> - “NoSQL” doesn't mean “no SQL at all”: some support a SQL variant.
> - Normalization means storing a customer's details **once**, referenced by key.

## Explore transactional data processing

📘 Microsoft Learn: [Explore transactional data processing](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/5-transactional-data-processing)

OLTP is the **shop till**: lots of small, fast sales all day. ACID is the till's promise: a sale **fully happens or doesn't**, the books **always balance**, two cashiers **don't mix up** each other's sales, and a **saved sale stays saved** even after a power cut.

<!-- widget: AcidTransfer -->

```mermaid
---
title: One bank transfer, all or nothing
---
flowchart LR
    B["BEGIN"] --> D["Take 100<br/>from account A"]
    D --> C["Add 100<br/>to account B"]
    C --> Q{"Did both work?"}
    Q -->|"Yes"| K["COMMIT<br/>saved for good"]
    Q -->|"No"| R["ROLLBACK<br/>as if it never happened"]
```

**Key facts**

- A **transactional system** records transactions: specific events the organization tracks, such as moving money between accounts or customer payments. A transaction is a **small, discrete unit of work**.
- Transactional systems are often **high-volume** (millions of transactions a day) and data must be **accessible quickly**. The work is called **Online Transactional Processing (OLTP)**.
- OLTP databases are optimized for **both read and write** operations, supporting **CRUD**: create, retrieve, update, delete.
- **Atomicity**: each transaction succeeds **completely or fails completely**.
- **Consistency**: transactions move data from one **valid state to another**.
- **Isolation**: **concurrent transactions can't interfere** with one another.
- **Durability**: once **committed**, a transaction **stays committed**, even if the system is switched off.
- OLTP systems support live **line of business (LOB)** applications.

| ACID property | Meaning | Bank transfer example ($40 from A to B) |
|---|---|---|
| Atomicity | All or nothing | Debit A and credit B both happen, or neither does |
| Consistency | Valid state to valid state | The total reflects the transfer correctly |
| Isolation | No interference between concurrent transactions | A balance check never sees A after and B before |
| Durability | Committed means committed | Balances survive a power-off |

> [!WARNING]
> **Exam traps**
>
> - **Isolation** is about **concurrent** transactions. **Atomicity** is about **all-or-nothing**.
> - **Durability** = survives a restart after commit.
> - OLTP is optimized for **reads and writes** (CRUD), not read-only analytics.

## Explore analytical data processing

📘 Microsoft Learn: [Explore analytical data processing](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/6-analytical-processing)

### Analytical processing: lakes, warehouses, lakehouses and semantic models

If OLTP is the shop till, analytics is the **head office looking at years of receipts**. Raw receipts go into a **lake**, are tidied into **warehouse** tables, and the most-asked totals are **pre-calculated** (semantic model) so reports load instantly.

```mermaid
---
title: From running the business to understanding it
---
flowchart LR
    O["Operational data<br/>OLTP"] -->|"ETL or ELT"| L["Data lake<br/>files"]
    L --> W["Data warehouse<br/>or lakehouse<br/>tables"]
    W --> M["Semantic model<br/>measures by dimension"]
    M --> R["Reports and<br/>dashboards"]
```

**Key facts**

- Analytical processing uses **read-only or read-mostly** systems storing **vast volumes of historical data** or business metrics, based on a snapshot or series of snapshots.
- Typical architecture: operational data is **extracted, transformed and loaded (ETL)** into a data lake, or **extracted and loaded first, transformed afterward (ELT)**, common in modern lakehouses.
- Data is loaded into a schema of tables: a **data lakehouse** (tabular abstractions over files) or a **data warehouse** (fully relational SQL engine).
- Data may be aggregated into an **OLAP model**, today usually called a **semantic model** (historically a **cube**). **Measures** from **fact tables** are calculated across **dimensions**. Power BI semantic models are a common example.
- **Data lakes**: large volumes of **file-based** data. **Data warehouses**: relational schema **optimized for reads** (reporting). **Lakehouses**: flexible lake storage + warehouse querying; may need some **denormalization**.
- Learn describes the OLAP model here as **pre-aggregated** across hierarchical levels, so you can **drill up/down** (region → city → address) and summaries return quickly.
- **Data scientists** work with files in the lake; **data analysts** query warehouse tables; **business users** consume pre-aggregated reports and dashboards.

| Store | What it is | Who typically uses it |
|---|---|---|
| Data lake | Large volumes of file-based data | Data scientists exploring and modeling |
| Data warehouse | Relational schema optimized for reads | Data analysts building reports |
| Data lakehouse | Lake storage + warehouse SQL semantics | Analysts and engineers |
| OLAP model (historically a cube) | Aggregated measures by dimension, fast summaries | Business users with dashboards |

> [!WARNING]
> **Exam traps**
>
> - **ETL** transforms before loading; **ELT** loads first, transforms afterward (common in lakehouses).
> - Semantic model = OLAP model = (historically) cube.
> - Watch the wording: the LP1 unit on analytics describes the OLAP model as **pre-aggregated** (the classic cube idea). The LP4 units add that today's Power BI/Fabric semantic models compute DAX aggregations **at query time**. Both are in Learn; questions here use the OLAP wording.
> - Lakehouse tables may be **denormalized** (some duplication) to speed up queries.

### Microsoft Fabric, Azure Databricks, Purview and the medallion architecture

The **medallion** idea is like sorting ore: **bronze** is raw rock, **silver** is cleaned and sorted, **gold** is polished and ready to sell. Fabric and Databricks are the **factories**; Purview is the **inspector** who knows where everything is and who may touch it.

**Key facts**

- **Microsoft Fabric**: a unified **software as a service (SaaS)** analytics platform bringing **storage, data engineering, data warehousing and reporting** together in a single workspace.
- **Azure Databricks**: a cloud analytics platform for **large-scale data engineering and data science**, using **Delta Lake** (Parquet + transaction log) as its default storage format.
- **Microsoft Purview**: unified **data security, governance and compliance**: discover, classify, protect and manage data across all your data sources.
- **Medallion architecture**: **Bronze** = raw data ingested as-is; **Silver** = cleansed and conformed (duplicates removed, data types standardized); **Gold** = aggregated, business-ready data.
- Teams use medallion for **clear quality boundaries** and because they can always **reprocess from the original Bronze** records.
- AI assistants: **Fabric includes Copilot**; **Azure Databricks includes AI assistive features such as Genie Code**.

| Layer | Contents | Why |
|---|---|---|
| Bronze | Raw data, no transformations | Keep originals for reprocessing |
| Silver | Cleansed, conformed, deduplicated | Consistent, trustworthy data |
| Gold | Aggregated, business-ready | Reporting and analytics use cases |

> [!WARNING]
> **Exam traps**
>
> - Fabric is **SaaS**. Databricks uses **Delta Lake** by default.
> - Purview is about **governance**, not running pipelines or reports.
> - Bronze = raw **as-is**; don't clean data in Bronze.

## Check yourself

- **Practice questions:** [lp1m1 on GitHub](../../practice/lp1m1.md), or [on the site](https://aryantripathi.dev/dp-900/lp-1/explore-core-data-concepts/practice) with hints and saved progress
- **Cheat sheet:** [Learning path 1](../cheatsheets/lp1.md)
- **Hands-on lab:** [lp1-formats-and-acid](../../labs/lp1-formats-and-acid/README.md)

---

Part of **DP-900 Prep**, a free course by Aryan Tripathi · [aryantripathi.dev/dp-900](https://aryantripathi.dev/dp-900) · Written from the public Microsoft Learn course DP-900T00. Not affiliated with Microsoft.
