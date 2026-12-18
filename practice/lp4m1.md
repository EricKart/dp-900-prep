# Practice: LP4 · M1 Explore fundamentals of large-scale analytics

> 55 questions · try each one before opening the hint, then the answer · [lesson](../content/lessons/lp4m1.md) · [interactive version](https://aryantripathi.dev/dp-900/lp-4/examine-components-of-modern-data-warehouse)

## 1. `lp4m1-001`

A company wants all analytics layers (storage, pipelines, warehouse and reports) in a single SaaS workspace on one tenant-wide lake. Which platform fits?

- **A.** Azure Table Storage
- **B.** Azure SQL Managed Instance
- **C.** Microsoft Fabric
- **D.** Azure Databricks

<details><summary>💡 Hint</summary>

One SaaS workspace with every analytics layer on a single lake.

</details>

<details><summary>✅ Answer</summary>

**C.** Microsoft Fabric

- A: Table Storage is key-value storage.
- B: Managed Instance is an OLTP database.
- C: Correct. Fabric organizes all layers into one SaaS workspace on OneLake.
- D: Databricks is a Spark platform in your subscription, not a single SaaS workspace.

All layers, one SaaS workspace → Fabric.

📘 Source: [Describe data warehousing architecture](https://learn.microsoft.com/en-us/training/modules/examine-components-of-modern-data-warehouse/2-describe-warehousing)

</details>

## 2. `lp4m1-002`

Which Azure analytics platform is built on Apache Spark and runs as a managed service inside your Azure subscription?

- **A.** Azure Databricks
- **B.** Power BI
- **C.** Microsoft Fabric
- **D.** Azure Files

<details><summary>💡 Hint</summary>

It's based on Spark and runs inside your own subscription, so it isn't the SaaS option.

</details>

<details><summary>✅ Answer</summary>

**A.** Azure Databricks

- A: Correct. Azure Databricks is built on Apache Spark and runs in your subscription.
- B: Power BI is for visualization.
- C: Fabric is a SaaS platform on OneLake.
- D: Azure Files is for file shares.

Spark platform in your subscription → Azure Databricks.

📘 Source: [Describe data warehousing architecture](https://learn.microsoft.com/en-us/training/modules/examine-components-of-modern-data-warehouse/2-describe-warehousing)

</details>

## 3. `lp4m1-003`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| A semantic model is the tabular model that underpins Power BI and Fabric. | ☐ |
| Today's preferred analytical model is the multidimensional cube. | ☐ |
| Azure Databricks uses XML as its native storage format. | ☐ |

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| A semantic model is the tabular model that underpins Power BI and Fabric. | Yes | Learn says so. |
| Today's preferred analytical model is the multidimensional cube. | No | Today the preferred approach is a semantic model; cubes are historical. |
| Azure Databricks uses XML as its native storage format. | No | Databricks, like Fabric, uses Delta Lake. |

Semantic models replace cubes; both platforms use Delta Lake.

📘 Source: [Describe data warehousing architecture](https://learn.microsoft.com/en-us/training/modules/examine-components-of-modern-data-warehouse/2-describe-warehousing)

</details>

## 4. `lp4m1-004`

In Azure Databricks, which component provides governance with fine-grained access control, data lineage and discovery?

- **A.** Unity Catalog
- **B.** Genie
- **C.** Delta Lake
- **D.** Databricks SQL

<details><summary>💡 Hint</summary>

Governance, lineage and discovery in one place. Which component's name suggests a central list of data?

</details>

<details><summary>✅ Answer</summary>

**A.** Unity Catalog

- A: Correct. Unity Catalog is the unified governance layer.
- B: Genie is the natural-language Q&A interface.
- C: Delta Lake is the storage format.
- D: Databricks SQL runs analytical queries.

Databricks governance → Unity Catalog.

📘 Source: [Describe data warehousing architecture](https://learn.microsoft.com/en-us/training/modules/examine-components-of-modern-data-warehouse/2-describe-warehousing)

</details>

## 5. `lp4m1-005`

A business user wants to ask 'What were last quarter's top products?' in plain English over Databricks data, without writing SQL. Which feature fits?

- **A.** Unity Catalog
- **B.** Genie in Databricks
- **C.** SSAS cubes
- **D.** Lakeflow pipelines

<details><summary>💡 Hint</summary>

Questions in plain English over Databricks data. It's a feature with a friendly name.

</details>

<details><summary>✅ Answer</summary>

**B.** Genie in Databricks

- A: Unity Catalog governs data; it doesn't answer questions.
- B: Correct. Genie generates and runs SQL from natural-language questions over Unity Catalog data.
- C: SSAS is a historical cube technology.
- D: Lakeflow builds pipelines.

Natural-language Q&A in Databricks → Genie.

📘 Source: [Describe data warehousing architecture](https://learn.microsoft.com/en-us/training/modules/examine-components-of-modern-data-warehouse/2-describe-warehousing)

</details>

## 6. `lp4m1-006`

A Fabric semantic model needs to read Delta tables in OneLake directly, without importing a separate copy of the data. Which mode does Learn describe?

- **A.** Serverless SQL
- **B.** Import mode with refresh
- **C.** Cube pre-aggregation
- **D.** Direct Lake

<details><summary>💡 Hint</summary>

The model reads the tables straight from where they are.

</details>

<details><summary>✅ Answer</summary>

**D.** Direct Lake

- A: Serverless SQL isn't the model mode Learn describes.
- B: Import copies the data into the model.
- C: Cubes pre-aggregated data, a historical approach.
- D: Correct. Direct Lake loads data directly from Delta tables in OneLake without importing a copy.

No separate copy → Direct Lake.

📘 Source: [Describe data warehousing architecture](https://learn.microsoft.com/en-us/training/modules/examine-components-of-modern-data-warehouse/2-describe-warehousing)

</details>

## 7. `lp4m1-007`

In a semantic model, when are DAX measure aggregations computed?

- **A.** When the model is deleted
- **B.** Once a year
- **C.** Before the data is loaded
- **D.** At query time

<details><summary>💡 Hint</summary>

Older cubes calculated totals in advance. Does a modern semantic model wait until someone asks?

</details>

<details><summary>✅ Answer</summary>

**D.** At query time

- A: Deleting a model doesn't compute anything.
- B: Aggregations aren't scheduled yearly.
- C: Pre-computing in advance is how cubes worked.
- D: Correct. Semantic models compute aggregations at query time rather than storing them in advance.

Semantic model: DAX measures computed at query time.

📘 Source: [Describe data warehousing architecture](https://learn.microsoft.com/en-us/training/modules/examine-components-of-modern-data-warehouse/2-describe-warehousing)

</details>

## 8. `lp4m1-008`

Match each Fabric component to its role.

Choices: **Fabric Lakehouse** · **Fabric Warehouse** · **Fabric Data Factory** · **Power BI**

- Lake storage with a SQL analytics endpoint over Delta tables
- Fully managed relational warehouse queried with T-SQL
- Pipelines and low-code transformations for ingestion
- Reports, dashboards and semantic models

<details><summary>✅ Answer</summary>

- Lake storage with a SQL analytics endpoint over Delta tables → **Fabric Lakehouse**. That's the Lakehouse.
- Fully managed relational warehouse queried with T-SQL → **Fabric Warehouse**. That's the Warehouse.
- Pipelines and low-code transformations for ingestion → **Fabric Data Factory**. That's Data Factory.
- Reports, dashboards and semantic models → **Power BI**. That's Power BI.

Lakehouse, Warehouse, Data Factory, Power BI.

📘 Source: [Describe data warehousing architecture](https://learn.microsoft.com/en-us/training/modules/examine-components-of-modern-data-warehouse/2-describe-warehousing)

</details>

## 9. `lp4m1-009`

Match each Azure Databricks component to its role.

Choices: **Databricks SQL** · **Databricks Notebooks** · **Unity Catalog** · **Genie**

- SQL warehouses (serverless, pro or classic) for analytical queries
- Collaborative Python, SQL, Scala and R for pipelines and ML
- Access control, lineage and discovery for data and AI assets
- Ask questions in natural language and get query results

<details><summary>💡 Hint</summary>

SQL analytics, code documents, governance or plain-language questions?

</details>

<details><summary>✅ Answer</summary>

- SQL warehouses (serverless, pro or classic) for analytical queries → **Databricks SQL**. That's Databricks SQL.
- Collaborative Python, SQL, Scala and R for pipelines and ML → **Databricks Notebooks**. That's Notebooks.
- Access control, lineage and discovery for data and AI assets → **Unity Catalog**. That's Unity Catalog.
- Ask questions in natural language and get query results → **Genie**. That's Genie.

SQL, notebooks, governance, natural-language Q&A.

📘 Source: [Describe data warehousing architecture](https://learn.microsoft.com/en-us/training/modules/examine-components-of-modern-data-warehouse/2-describe-warehousing)

</details>

## 10. `lp4m1-010`

An architect lists the general elements of a large-scale analytics architecture. Which TWO are on Learn's list? (Select two.)

- **A.** Data ingestion and processing
- **B.** An analytical data model
- **C.** A point-of-sale till system
- **D.** A VPN gateway for every analyst

<details><summary>💡 Hint</summary>

Think of the stages between source systems and reports. Tills and gateways aren't stages.

</details>

<details><summary>✅ Answer</summary>

**A.** Data ingestion and processing  
**B.** An analytical data model

- A: Correct. Ingestion and processing is a core element.
- B: Correct. Analytical data models make reporting easier.
- C: A till system is an OLTP source, not an architecture element.
- D: VPN gateways aren't part of this architecture.

Ingest → store → model → visualize (plus AI assistance).

📘 Source: [Describe data warehousing architecture](https://learn.microsoft.com/en-us/training/modules/examine-components-of-modern-data-warehouse/2-describe-warehousing)

</details>

## 11. `lp4m1-011`

Large volumes of data are processed in parallel during ingestion. What does Learn say often performs this processing?

- **A.** A single laptop running Excel
- **B.** The OLTP database during business hours
- **C.** Distributed systems using multi-node clusters
- **D.** A printed report

<details><summary>💡 Hint</summary>

"In parallel" means many machines sharing the work.

</details>

<details><summary>✅ Answer</summary>

**C.** Distributed systems using multi-node clusters

- A: A single machine can't process high volumes in parallel.
- B: Running heavy processing on OLTP hurts live apps.
- C: Correct. Processing is often done by distributed systems using multi-node clusters.
- D: A report doesn't process data.

High-volume parallel processing → distributed clusters.

📘 Source: [Describe data warehousing architecture](https://learn.microsoft.com/en-us/training/modules/examine-components-of-modern-data-warehouse/2-describe-warehousing)

</details>

## 12. `lp4m1-012`

A team must choose between Fabric and Databricks. They want code-first Spark workflows, multicloud portability and a platform their engineers already know. Which fits better?

- **A.** Microsoft Fabric Warehouse
- **B.** Azure Databricks
- **C.** Power BI alone
- **D.** Azure Table Storage

<details><summary>✅ Answer</summary>

**B.** Azure Databricks

- A: Fabric Warehouse is T-SQL warehousing.
- B: Correct. Databricks is a common choice for code-first Spark, multicloud portability and existing expertise.
- C: Power BI is visualization.
- D: Table Storage is key-value storage.

Code-first Spark + multicloud + existing skills → Databricks.

📘 Source: [Describe data warehousing architecture](https://learn.microsoft.com/en-us/training/modules/examine-components-of-modern-data-warehouse/2-describe-warehousing)

</details>

## 13. `lp4m1-013`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Copilot in Fabric and Power BI can't help with DAX or SQL queries. | ☐ |
| Genie answers questions over data registered in Unity Catalog. | ☐ |
| Self-service reporting is limited to data engineers. | ☐ |
| Historically, cubes stored pre-aggregated values across dimensions. | ☐ |

<details><summary>💡 Hint</summary>

AI assistants help with code, and self-service means business users can do it themselves.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Copilot in Fabric and Power BI can't help with DAX or SQL queries. | No | Learn: Copilot helps generate DAX and SQL queries. |
| Genie answers questions over data registered in Unity Catalog. | Yes | Learn says so. |
| Self-service reporting is limited to data engineers. | No | Non-technical users can perform self-service analysis and reporting. |
| Historically, cubes stored pre-aggregated values across dimensions. | Yes | Learn says so. |

Copilot and Genie help; self-service is for everyone; cubes pre-aggregated.

📘 Source: [Describe data warehousing architecture](https://learn.microsoft.com/en-us/training/modules/examine-components-of-modern-data-warehouse/2-describe-warehousing)

</details>

## 14. `lp4m1-014`

A report must show KPIs, trends and comparisons, and analysts also build from the model. Where does visualization sit in Learn's architecture?

- **A.** Before ingestion, to design the source data
- **B.** At the end, consuming models and stores
- **C.** Inside the OLTP database
- **D.** Between OLTP writes

<details><summary>✅ Answer</summary>

**B.** At the end, consuming models and stores

- A: Visualization comes after data is ingested and modeled.
- B: Correct. Analysts consume analytical models and stores to create reports and dashboards.
- C: Reports read analytical models, not OLTP internals.
- D: Visualization isn't part of transaction writes.

Visualization consumes models and stores.

📘 Source: [Describe data warehousing architecture](https://learn.microsoft.com/en-us/training/modules/examine-components-of-modern-data-warehouse/2-describe-warehousing)

</details>

## 15. `lp4m1-015`

Match each AI feature to the platform Learn associates it with.

Choices: **Microsoft Fabric / Power BI** · **Azure Databricks**

- Copilot generates DAX and summarizes reports
- Genie generates and runs SQL over Unity Catalog data
- Natural-language help writing SQL in the warehouse
- Conversational interface for questions over governed tables

<details><summary>💡 Hint</summary>

One platform's assistant is Copilot. The other has Genie.

</details>

<details><summary>✅ Answer</summary>

- Copilot generates DAX and summarizes reports → **Microsoft Fabric / Power BI**. Copilot is in Fabric and Power BI.
- Genie generates and runs SQL over Unity Catalog data → **Azure Databricks**. Genie is in Databricks.
- Natural-language help writing SQL in the warehouse → **Microsoft Fabric / Power BI**. Copilot in Fabric helps write SQL.
- Conversational interface for questions over governed tables → **Azure Databricks**. That's Genie.

Copilot → Fabric/Power BI; Genie → Databricks.

📘 Source: [Describe data warehousing architecture](https://learn.microsoft.com/en-us/training/modules/examine-components-of-modern-data-warehouse/2-describe-warehousing)

</details>

## 16. `lp4m1-016`

A company uses Microsoft Fabric. Which TWO statements about its storage match Learn? (Select two.)

- **A.** Every Fabric workload reads and writes OneLake directly
- **B.** Delta Lake is the standard format for lakehouse data
- **C.** Fabric stores lakehouse tables as XML
- **D.** Each workload keeps its own separate copy of the data

<details><summary>✅ Answer</summary>

**A.** Every Fabric workload reads and writes OneLake directly  
**B.** Delta Lake is the standard format for lakehouse data

- A: Correct. Fabric services read from and write to OneLake directly instead of copying between silos.
- B: Correct. Delta Lake is the standard open-source lakehouse format.
- C: Lakehouse tables use Delta Lake.
- D: Avoiding separate copies is the point of OneLake.

OneLake + Delta Lake, no silos.

📘 Source: [Describe data warehousing architecture](https://learn.microsoft.com/en-us/training/modules/examine-components-of-modern-data-warehouse/2-describe-warehousing)

</details>

## 17. `lp4m1-017`

Which Fabric component would a team choose for structured analytics with strong schema enforcement, queried with T-SQL?

- **A.** Fabric Lakehouse notebooks
- **B.** OneLake shortcuts
- **C.** Eventstream
- **D.** Fabric Warehouse

<details><summary>💡 Hint</summary>

Strong schema and T-SQL for structured data: which store is the relational one?

</details>

<details><summary>✅ Answer</summary>

**D.** Fabric Warehouse

- A: Lakehouse notebooks suit Spark and mixed data.
- B: Shortcuts reference external storage.
- C: Eventstream handles streaming ingestion.
- D: Correct. Fabric Warehouse is a fully managed relational warehouse with T-SQL and strong schema enforcement.

T-SQL + strong schema enforcement → Fabric Warehouse.

📘 Source: [Describe data warehousing architecture](https://learn.microsoft.com/en-us/training/modules/examine-components-of-modern-data-warehouse/2-describe-warehousing)

</details>

## 18. `lp4m1-018`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Azure Databricks runs as a managed service inside your Azure subscription. | ☐ |
| Databricks SQL warehouses come in a single classic type. | ☐ |
| Direct Lake mode imports a separate copy of the data into the semantic model. | ☐ |
| Fabric Lakehouse exposes data through a SQL analytics endpoint. | ☐ |

<details><summary>💡 Hint</summary>

Direct Lake avoids making a copy. Databricks SQL warehouses come in more than one type.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Azure Databricks runs as a managed service inside your Azure subscription. | Yes | Learn says so. |
| Databricks SQL warehouses come in a single classic type. | No | Learn lists serverless, pro and classic SQL warehouses. |
| Direct Lake mode imports a separate copy of the data into the semantic model. | No | Direct Lake loads directly from Delta tables without importing a copy. |
| Fabric Lakehouse exposes data through a SQL analytics endpoint. | Yes | Learn says so. |

Databricks in your subscription; SQL warehouse types; Direct Lake avoids copies; Lakehouse SQL endpoint.

📘 Source: [Describe data warehousing architecture](https://learn.microsoft.com/en-us/training/modules/examine-components-of-modern-data-warehouse/2-describe-warehousing)

</details>

## 19. `lp4m1-019`

Data in Amazon S3 must stay in place for compliance, but analysts want to query it from a Fabric Lakehouse. What fits?

- **A.** A OneLake shortcut
- **B.** An Eventstream
- **C.** Mirroring into OneLake
- **D.** A nightly copy pipeline

<details><summary>✅ Answer</summary>

**A.** A OneLake shortcut

- A: Correct. A shortcut is a live reference to external storage, with no movement or duplication.
- B: Eventstream ingests streaming events.
- C: Mirroring replicates databases into OneLake.
- D: A copy pipeline moves data out of S3.

Query in place, no copy → shortcut.

📘 Source: [Explore data ingestion pipelines](https://learn.microsoft.com/en-us/training/modules/examine-components-of-modern-data-warehouse/3-data-ingestion-pipelines)

</details>

## 20. `lp4m1-020`

An analyst who doesn't write code wants reusable, visual transformation logic in Fabric. Which tool fits?

- **A.** Azure Data Explorer
- **B.** Lakeflow pipelines
- **C.** Fabric Notebooks
- **D.** Dataflows Gen2

<details><summary>✅ Answer</summary>

**D.** Dataflows Gen2

- A: Data Explorer queries logs.
- B: Lakeflow is Databricks' declarative framework.
- C: Notebooks are code-first.
- D: Correct. Dataflows Gen2 are low-code and visual, using Power Query.

Low-code, visual → Dataflows Gen2.

📘 Source: [Explore data ingestion pipelines](https://learn.microsoft.com/en-us/training/modules/examine-components-of-modern-data-warehouse/3-data-ingestion-pipelines)

</details>

## 21. `lp4m1-021`

An Azure SQL database must be continuously copied into OneLake in near-real-time, without writing pipelines. Which Fabric feature fits?

- **A.** Shortcuts
- **B.** Dataflows Gen2
- **C.** Mirroring
- **D.** Notebooks

<details><summary>💡 Hint</summary>

Continuous copying of a whole database with no pipelines to write.

</details>

<details><summary>✅ Answer</summary>

**C.** Mirroring

- A: Shortcuts reference storage; they don't replicate databases.
- B: Dataflows are scheduled transformations.
- C: Correct. Mirroring continuously replicates databases such as Azure SQL Database into OneLake.
- D: Notebooks would require code.

Continuous near-real-time database replica → mirroring.

📘 Source: [Explore data ingestion pipelines](https://learn.microsoft.com/en-us/training/modules/examine-components-of-modern-data-warehouse/3-data-ingestion-pipelines)

</details>

## 22. `lp4m1-022`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Fabric Data Factory is the recommended starting point for pipeline-based ingestion in Fabric. | ☐ |
| OneLake shortcuts copy external data into Fabric every night. | ☐ |
| Eventstream can't connect to Apache Kafka. | ☐ |

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Fabric Data Factory is the recommended starting point for pipeline-based ingestion in Fabric. | Yes | Learn says so. |
| OneLake shortcuts copy external data into Fabric every night. | No | Shortcuts are live references with no movement or duplication. |
| Eventstream can't connect to Apache Kafka. | No | Eventstream connects to Event Hubs, Kafka, IoT Hub and custom endpoints. |

Data Factory first; shortcuts don't copy; Eventstream reads Kafka.

📘 Source: [Explore data ingestion pipelines](https://learn.microsoft.com/en-us/training/modules/examine-components-of-modern-data-warehouse/3-data-ingestion-pipelines)

</details>

## 23. `lp4m1-023`

IoT devices send continuous events through Azure IoT Hub, and the team wants them filtered and landed in an Eventhouse. Which Fabric tool fits?

- **A.** OneLake shortcuts
- **B.** Mirroring
- **C.** Dataflows Gen2
- **D.** Eventstream

<details><summary>💡 Hint</summary>

The events are continuous, and they need filtering on the way in.

</details>

<details><summary>✅ Answer</summary>

**D.** Eventstream

- A: Shortcuts reference storage.
- B: Mirroring replicates databases.
- C: Dataflows are batch transformations.
- D: Correct. Eventstream ingests, routes, filters and transforms streaming events.

Live events → Eventstream.

📘 Source: [Explore data ingestion pipelines](https://learn.microsoft.com/en-us/training/modules/examine-components-of-modern-data-warehouse/3-data-ingestion-pipelines)

</details>

## 24. `lp4m1-024`

A team needs a pipeline outside Fabric that loads an Azure SQL Database from on-premises sources. Which service does Learn describe?

- **A.** Power BI
- **B.** Azure Data Factory
- **C.** Fabric Eventstream
- **D.** OneLake file explorer

<details><summary>💡 Hint</summary>

The pipeline has to run outside Fabric, on-premises sources included.

</details>

<details><summary>✅ Answer</summary>

**B.** Azure Data Factory

- A: Power BI visualizes data.
- B: Correct. Azure Data Factory is the standalone service for pipelines outside Fabric, including hybrid sources.
- C: Eventstream handles streaming events in Fabric.
- D: OneLake file explorer browses OneLake.

Pipelines outside Fabric → Azure Data Factory.

📘 Source: [Explore data ingestion pipelines](https://learn.microsoft.com/en-us/training/modules/examine-components-of-modern-data-warehouse/3-data-ingestion-pipelines)

</details>

## 25. `lp4m1-025`

A source has no built-in connector and needs custom transformation logic before landing in a Lakehouse Delta table. What does Learn suggest?

- **A.** OneLake shortcuts
- **B.** Mirroring
- **C.** Dataflows Gen2 by themselves
- **D.** Fabric Notebooks

<details><summary>💡 Hint</summary>

No connector and custom logic means writing code.

</details>

<details><summary>✅ Answer</summary>

**D.** Fabric Notebooks

- A: Shortcuts reference storage locations; they don't transform data.
- B: Mirroring supports specific databases.
- C: Dataflows are low-code; Learn points to notebooks for this case.
- D: Correct. Notebooks are a code-first escape hatch when no connector exists or custom logic is needed.

No connector + custom logic → notebooks.

📘 Source: [Explore data ingestion pipelines](https://learn.microsoft.com/en-us/training/modules/examine-components-of-modern-data-warehouse/3-data-ingestion-pipelines)

</details>

## 26. `lp4m1-026`

A pipeline must load files, run a stored procedure, then invoke a notebook, in one workflow. What are these steps called in a Fabric pipeline?

- **A.** Shortcuts
- **B.** Partitions
- **C.** Activities
- **D.** Eventhouses

<details><summary>💡 Hint</summary>

Copying, running a procedure, calling a notebook: what is each step in a pipeline called?

</details>

<details><summary>✅ Answer</summary>

**C.** Activities

- A: Shortcuts are references to storage.
- B: Partitions organize data.
- C: Correct. Pipelines consist of one or more activities that operate on data.
- D: Eventhouses host KQL databases.

Pipeline steps → activities.

📘 Source: [Explore data ingestion pipelines](https://learn.microsoft.com/en-us/training/modules/examine-components-of-modern-data-warehouse/3-data-ingestion-pipelines)

</details>

## 27. `lp4m1-027`

Match each ingestion need to the Fabric tool.

Choices: **Pipelines** · **Dataflows Gen2** · **Shortcuts** · **Mirroring** · **Eventstream**

- Orchestrate multi-step movement in sequence or parallel
- Visual Power Query transformations
- Reference Google Cloud Storage data without copying
- Replicate a Snowflake database continuously
- Route and filter Kafka events

<details><summary>✅ Answer</summary>

- Orchestrate multi-step movement in sequence or parallel → **Pipelines**. Pipelines orchestrate activities.
- Visual Power Query transformations → **Dataflows Gen2**. Dataflows Gen2 use Power Query.
- Reference Google Cloud Storage data without copying → **Shortcuts**. Shortcuts reference external storage.
- Replicate a Snowflake database continuously → **Mirroring**. Mirroring supports Snowflake.
- Route and filter Kafka events → **Eventstream**. Eventstream handles streaming events.

Five Fabric ingestion doors.

📘 Source: [Explore data ingestion pipelines](https://learn.microsoft.com/en-us/training/modules/examine-components-of-modern-data-warehouse/3-data-ingestion-pipelines)

</details>

## 28. `lp4m1-028`

After mirroring a Cosmos DB database into Fabric, how do analysts query the replicated data?

- **A.** By exporting all of it to CSV files first
- **B.** Through its automatic SQL analytics endpoint
- **C.** Through an Azure Files share mapped to Fabric
- **D.** Through the Cosmos DB portal and nothing else

<details><summary>💡 Hint</summary>

Mirrored data can be queried with T-SQL. Fabric creates something for that automatically.

</details>

<details><summary>✅ Answer</summary>

**B.** Through its automatic SQL analytics endpoint

- A: No export is needed.
- B: Correct. Mirrored data is queryable through a SQL analytics endpoint that Fabric creates.
- C: Azure Files isn't involved.
- D: The data is in OneLake and queryable in Fabric.

Mirrored databases get a SQL analytics endpoint.

📘 Source: [Explore data ingestion pipelines](https://learn.microsoft.com/en-us/training/modules/examine-components-of-modern-data-warehouse/3-data-ingestion-pipelines)

</details>

## 29. `lp4m1-029`

Which TWO statements about Azure Data Factory and Fabric Data Factory are true? (Select two.)

- **A.** Fabric Data Factory can't save output to a Warehouse
- **B.** Azure Data Factory uses linked services instead of connections
- **C.** Both use a pipeline-based model
- **D.** Azure Data Factory runs inside Fabric alone

<details><summary>💡 Hint</summary>

They share the same design approach, but one of them has an older name for its saved connections.

</details>

<details><summary>✅ Answer</summary>

**B.** Azure Data Factory uses linked services instead of connections  
**C.** Both use a pipeline-based model

- A: Pipelines can save to a Lakehouse or Warehouse.
- B: Correct. ADF uses linked services; Fabric uses connections.
- C: Correct. Both use pipelines, so skills transfer.
- D: ADF is the standalone service outside Fabric.

Same pipeline model; linked services vs connections.

📘 Source: [Explore data ingestion pipelines](https://learn.microsoft.com/en-us/training/modules/examine-components-of-modern-data-warehouse/3-data-ingestion-pipelines)

</details>

## 30. `lp4m1-030`

In Azure Databricks, a team wants to declare what output tables should contain and let the platform handle ordering, dependencies and incremental updates. Which option fits?

- **A.** OneLake shortcuts
- **B.** Fabric Eventstream
- **C.** Lakeflow pipelines
- **D.** Databricks Notebooks by themselves

<details><summary>💡 Hint</summary>

"Declare what the output should contain": which Databricks option is declarative?

</details>

<details><summary>✅ Answer</summary>

**C.** Lakeflow pipelines

- A: Shortcuts are a Fabric storage feature.
- B: Eventstream is a Fabric streaming tool.
- C: Correct. Lakeflow pipelines are declarative and handle execution order and incremental processing.
- D: Notebooks are better for ad-hoc work.

Declarative, incremental Databricks pipelines → Lakeflow.

📘 Source: [Explore data ingestion pipelines](https://learn.microsoft.com/en-us/training/modules/examine-components-of-modern-data-warehouse/3-data-ingestion-pipelines)

</details>

## 31. `lp4m1-031`

A company must keep data in its own ADLS Gen2 account for cost reasons, but wants it to appear inside a Fabric Lakehouse with no pipelines. Which choice fits, and why?

- **A.** Mirroring, because it copies files nightly
- **B.** A shortcut, because it references data in place
- **C.** An Eventhouse, because it stores files
- **D.** Dataflows Gen2, because they avoid storage

<details><summary>✅ Answer</summary>

**B.** A shortcut, because it references data in place

- A: Mirroring continuously replicates databases; it isn't a nightly file copy.
- B: Correct. Shortcuts make external data appear in the Lakehouse with no movement or duplication.
- C: Eventhouses host KQL databases for streaming data.
- D: Dataflows transform and load data.

Stay in place + appear in Fabric → shortcut.

📘 Source: [Explore data ingestion pipelines](https://learn.microsoft.com/en-us/training/modules/examine-components-of-modern-data-warehouse/3-data-ingestion-pipelines)

</details>

## 32. `lp4m1-032`

Match each scenario to the best ingestion option.

Choices: **Fabric Notebooks** · **Azure Data Factory** · **Lakeflow pipelines** · **Mirroring**

- Read a REST API that has no Fabric connector, in PySpark
- Integrate on-premises sources into Azure SQL Database, outside Fabric
- Production incremental pipelines on Delta Lake in Databricks
- Keep OneLake in sync with an operational Azure SQL database

<details><summary>💡 Hint</summary>

Custom code, pipelines outside Fabric, declarative pipelines in Databricks, or a continuous copy?

</details>

<details><summary>✅ Answer</summary>

- Read a REST API that has no Fabric connector, in PySpark → **Fabric Notebooks**. Notebooks are the code-first option.
- Integrate on-premises sources into Azure SQL Database, outside Fabric → **Azure Data Factory**. ADF handles hybrid pipelines outside Fabric.
- Production incremental pipelines on Delta Lake in Databricks → **Lakeflow pipelines**. Lakeflow is declarative and incremental.
- Keep OneLake in sync with an operational Azure SQL database → **Mirroring**. Mirroring replicates continuously.

Pick by platform, coding style and freshness.

📘 Source: [Explore data ingestion pipelines](https://learn.microsoft.com/en-us/training/modules/examine-components-of-modern-data-warehouse/3-data-ingestion-pipelines)

</details>

## 33. `lp4m1-033`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Mirroring requires you to author a pipeline for each table. | ☐ |
| Eventstream can land events in an Eventhouse that hosts KQL databases. | ☐ |
| Databricks Notebooks can be scheduled as jobs. | ☐ |
| OneLake shortcuts are limited to Azure storage accounts. | ☐ |

<details><summary>💡 Hint</summary>

Mirroring exists so that you don't build pipelines. Shortcuts can reach beyond Azure.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Mirroring requires you to author a pipeline for each table. | No | You configure the source once; Fabric handles change tracking and replication. |
| Eventstream can land events in an Eventhouse that hosts KQL databases. | Yes | Learn says so. |
| Databricks Notebooks can be scheduled as jobs. | Yes | Learn says notebooks can be operationalized as jobs. |
| OneLake shortcuts are limited to Azure storage accounts. | No | Shortcuts can also point to Amazon S3 and Google Cloud Storage. |

Mirroring is pipeline-free; Eventhouse; scheduled notebooks; GCS shortcuts.

📘 Source: [Explore data ingestion pipelines](https://learn.microsoft.com/en-us/training/modules/examine-components-of-modern-data-warehouse/3-data-ingestion-pipelines)

</details>

## 34. `lp4m1-034`

A data lead compares shortcuts and mirroring. Which TWO statements are correct? (Select two.)

- **A.** Mirroring replicates a database into OneLake in near-real-time
- **B.** Shortcuts continuously copy databases
- **C.** Mirroring needs a pipeline per table
- **D.** Shortcuts avoid data movement and duplication

<details><summary>💡 Hint</summary>

One points to data where it is; the other keeps a copy up to date.

</details>

<details><summary>✅ Answer</summary>

**A.** Mirroring replicates a database into OneLake in near-real-time  
**D.** Shortcuts avoid data movement and duplication

- A: Correct. Mirroring continuously replicates into OneLake.
- B: Shortcuts don't copy.
- C: Mirroring needs no pipeline authoring.
- D: Correct. Shortcuts are live references without copying.

Shortcut = reference; mirror = replica.

📘 Source: [Explore data ingestion pipelines](https://learn.microsoft.com/en-us/training/modules/examine-components-of-modern-data-warehouse/3-data-ingestion-pipelines)

</details>

## 35. `lp4m1-035`

A team builds a Fabric pipeline and wants one step to run a notebook and another to run a stored procedure, then save the results to a Warehouse. What does Learn say?

- **A.** Results can't be saved to a Warehouse
- **B.** Pipelines just copy files
- **C.** Notebooks can't be called from pipelines
- **D.** Pipelines can do all of this in one workflow

<details><summary>💡 Hint</summary>

A pipeline can coordinate different kinds of steps. Is anything in the request unsupported?

</details>

<details><summary>✅ Answer</summary>

**D.** Pipelines can do all of this in one workflow

- A: Warehouses are supported destinations.
- B: Pipelines do more than copy files.
- C: Pipelines can invoke notebooks.
- D: Correct. Pipelines can load data, run stored procedures, invoke notebooks and save to a Lakehouse or Warehouse.

One pipeline, many activities.

📘 Source: [Explore data ingestion pipelines](https://learn.microsoft.com/en-us/training/modules/examine-components-of-modern-data-warehouse/3-data-ingestion-pipelines)

</details>

## 36. `lp4m1-036`

Put this Fabric streaming flow in order.

- Devices send events to Azure IoT Hub
- Events land in an Eventhouse for KQL analysis
- Eventstream connects to IoT Hub
- Eventstream filters and transforms the events

<details><summary>💡 Hint</summary>

Events enter the stream, are processed, land in a store, and only then can be queried.

</details>

<details><summary>✅ Answer</summary>

1. Devices send events to Azure IoT Hub
2. Eventstream connects to IoT Hub
3. Eventstream filters and transforms the events
4. Events land in an Eventhouse for KQL analysis

Source → Eventstream → transform → Eventhouse.

📘 Source: [Explore data ingestion pipelines](https://learn.microsoft.com/en-us/training/modules/examine-components-of-modern-data-warehouse/3-data-ingestion-pipelines)

</details>

## 37. `lp4m1-037`

Which language or tool does Learn say Dataflows Gen2 use for transformations?

- **A.** Cassandra CQL
- **B.** Kusto (KQL)
- **C.** Power Query
- **D.** Gremlin

<details><summary>✅ Answer</summary>

**C.** Power Query

- A: CQL is Cassandra's language.
- B: KQL queries Eventhouses.
- C: Correct. Dataflows Gen2 build transformation logic using Power Query.
- D: Gremlin is a graph language.

Dataflows Gen2 → Power Query.

📘 Source: [Explore data ingestion pipelines](https://learn.microsoft.com/en-us/training/modules/examine-components-of-modern-data-warehouse/3-data-ingestion-pipelines)

</details>

## 38. `lp4m1-038`

A warehouse stores sales amounts in a central table linked to customer, product, store and date tables. What is this schema called?

- **A.** A star schema
- **B.** A file schema
- **C.** A key-value schema
- **D.** A graph schema

<details><summary>💡 Hint</summary>

Picture one table in the middle with others around it.

</details>

<details><summary>✅ Answer</summary>

**A.** A star schema

- A: Correct. A central fact table related to dimension tables is a star schema.
- B: File schemas aren't this design.
- C: Key-value stores don't relate fact and dimension tables.
- D: Graphs store nodes and edges.

Fact + dimensions → star schema.

📘 Source: [Explore analytical data stores](https://learn.microsoft.com/en-us/training/modules/examine-components-of-modern-data-warehouse/4-analytical-data-stores)

</details>

## 39. `lp4m1-039`

In a star schema, which table holds the numeric values to aggregate, such as sales amounts?

- **A.** A partition key
- **B.** A view
- **C.** A dimension table
- **D.** The fact table

<details><summary>💡 Hint</summary>

Numbers are recorded for each event. Which table sits in the center?

</details>

<details><summary>✅ Answer</summary>

**D.** The fact table

- A: Partition keys belong to NoSQL stores.
- B: Views are virtual tables.
- C: Dimension tables hold the entities you aggregate by.
- D: Correct. Numeric values are stored in central fact tables.

Numbers → fact table; descriptions → dimensions.

📘 Source: [Explore analytical data stores](https://learn.microsoft.com/en-us/training/modules/examine-components-of-modern-data-warehouse/4-analytical-data-stores)

</details>

## 40. `lp4m1-040`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| A data warehouse is a relational database optimized for analytics. | ☐ |
| Data lakes commonly use schema-on-read. | ☐ |
| A data lake can't store unstructured data. | ☐ |

<details><summary>💡 Hint</summary>

Lakes accept any file, and they apply structure when the data is read.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| A data warehouse is a relational database optimized for analytics. | Yes | Learn says so. |
| Data lakes commonly use schema-on-read. | Yes | Schemas are applied when data is read. |
| A data lake can't store unstructured data. | No | Lakes support structured, semi-structured and unstructured data. |

Warehouse = relational analytics; lake = schema-on-read, any data.

📘 Source: [Explore analytical data stores](https://learn.microsoft.com/en-us/training/modules/examine-components-of-modern-data-warehouse/4-analytical-data-stores)

</details>

## 41. `lp4m1-041`

A team creates a Fabric Lakehouse. What does Fabric create automatically so they can query its tables with SQL?

- **A.** A Cosmos DB account
- **B.** An Azure SQL Managed Instance
- **C.** A Power BI dashboard
- **D.** A SQL analytics endpoint

<details><summary>💡 Hint</summary>

They want to query with SQL right away. What comes with every lakehouse?

</details>

<details><summary>✅ Answer</summary>

**D.** A SQL analytics endpoint

- A: Cosmos DB isn't created.
- B: Managed Instance isn't created.
- C: Dashboards aren't created automatically.
- D: Correct. When you create a Fabric Lakehouse, a SQL analytics endpoint is created automatically.

Lakehouse → automatic SQL analytics endpoint.

📘 Source: [Explore analytical data stores](https://learn.microsoft.com/en-us/training/modules/examine-components-of-modern-data-warehouse/4-analytical-data-stores)

</details>

## 42. `lp4m1-042`

Which open-source format enables lakehouses in both Microsoft Fabric and Azure Databricks?

- **A.** Apache Avro
- **B.** Delta Lake
- **C.** XML files
- **D.** CSV files

<details><summary>💡 Hint</summary>

It adds transactions on top of Parquet, and both platforms support it.

</details>

<details><summary>✅ Answer</summary>

**B.** Delta Lake

- A: Avro is a row-based file format.
- B: Correct. Delta Lake is the standard lakehouse format used by both.
- C: XML isn't a lakehouse table format.
- D: CSV has no transaction support.

Lakehouse format → Delta Lake.

📘 Source: [Explore analytical data stores](https://learn.microsoft.com/en-us/training/modules/examine-components-of-modern-data-warehouse/4-analytical-data-stores)

</details>

## 43. `lp4m1-043`

A product dimension is split into Product and ProductCategory tables to represent a hierarchy. What does this turn the star schema into?

- **A.** A partition
- **B.** A flat file
- **C.** A snowflake schema
- **D.** A graph schema

<details><summary>💡 Hint</summary>

The points of the star now have branches of their own.

</details>

<details><summary>✅ Answer</summary>

**C.** A snowflake schema

- A: Partitions organize data in NoSQL stores.
- B: A flat file has no table relationships.
- C: Correct. Adding tables for dimension hierarchies extends a star schema into a snowflake schema.
- D: Graphs are a NoSQL model.

Hierarchy tables on dimensions → snowflake schema.

📘 Source: [Explore analytical data stores](https://learn.microsoft.com/en-us/training/modules/examine-components-of-modern-data-warehouse/4-analytical-data-stores)

</details>

## 44. `lp4m1-044`

A team has a mix of semi-structured data and runs machine-learning workflows with notebooks. Which Fabric store does Learn say fits?

- **A.** Azure SQL VM
- **B.** Fabric Warehouse
- **C.** Fabric Lakehouse
- **D.** Azure Table Storage

<details><summary>✅ Answer</summary>

**C.** Fabric Lakehouse

- A: A SQL VM is an OLTP database.
- B: The Warehouse suits structured data and T-SQL users.
- C: Correct. The Lakehouse suits mixed or semi-structured data and ML workflows.
- D: Table Storage is key-value.

Mixed data + ML → Fabric Lakehouse.

📘 Source: [Explore analytical data stores](https://learn.microsoft.com/en-us/training/modules/examine-components-of-modern-data-warehouse/4-analytical-data-stores)

</details>

## 45. `lp4m1-045`

Hundreds of analysts run T-SQL reports at once on structured data that needs strong schema enforcement. Which Fabric store fits?

- **A.** Fabric Warehouse
- **B.** Fabric Lakehouse notebooks
- **C.** Eventhouse
- **D.** OneLake shortcuts

<details><summary>💡 Hint</summary>

T-SQL, strict schema and many users at the same time: which store is relational?

</details>

<details><summary>✅ Answer</summary>

**A.** Fabric Warehouse

- A: Correct. The Warehouse suits structured data, SQL teams, strong schema enforcement and many concurrent users.
- B: Notebooks suit Spark and ML.
- C: Eventhouses suit streaming KQL analytics.
- D: Shortcuts reference external data.

Structured + T-SQL + concurrency → Fabric Warehouse.

📘 Source: [Explore analytical data stores](https://learn.microsoft.com/en-us/training/modules/examine-components-of-modern-data-warehouse/4-analytical-data-stores)

</details>

## 46. `lp4m1-046`

Match each store to its description.

Choices: **Data warehouse** · **Data lake** · **Data lakehouse**

- Relational schema optimized for analytics, queried with SQL
- Files on a distributed file system, schema applied on read
- Lake files exposed as Delta tables through a SQL endpoint

<details><summary>✅ Answer</summary>

- Relational schema optimized for analytics, queried with SQL → **Data warehouse**. That's a warehouse.
- Files on a distributed file system, schema applied on read → **Data lake**. That's a lake.
- Lake files exposed as Delta tables through a SQL endpoint → **Data lakehouse**. That's a lakehouse.

Warehouse, lake, lakehouse.

📘 Source: [Explore analytical data stores](https://learn.microsoft.com/en-us/training/modules/examine-components-of-modern-data-warehouse/4-analytical-data-stores)

</details>

## 47. `lp4m1-047`

Which TWO capabilities does Delta Lake add on top of Parquet files, according to Learn? (Select two.)

- **A.** Automatic conversion to XML
- **B.** Schema enforcement for tables
- **C.** A graph query language
- **D.** Transactional consistency

<details><summary>💡 Hint</summary>

Parquet alone doesn't check structure or protect against half-finished writes.

</details>

<details><summary>✅ Answer</summary>

**B.** Schema enforcement for tables  
**D.** Transactional consistency

- A: Delta doesn't convert to XML.
- B: Correct. Delta tables can enforce schemas.
- C: Graph queries are Gremlin's domain.
- D: Correct. Delta adds transactional consistency.

Delta Lake: schemas, transactions, batch + streaming, SQL API.

📘 Source: [Explore analytical data stores](https://learn.microsoft.com/en-us/training/modules/examine-components-of-modern-data-warehouse/4-analytical-data-stores)

</details>

## 48. `lp4m1-048`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Fabric Warehouse data is stored outside OneLake. | ☐ |
| Apache Spark is commonly used to process queries on data lake files. | ☐ |
| A snowflake schema has fewer tables than the equivalent star schema. | ☐ |

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Fabric Warehouse data is stored outside OneLake. | No | Fabric Warehouse data also lives in OneLake. |
| Apache Spark is commonly used to process queries on data lake files. | Yes | Learn says so. |
| A snowflake schema has fewer tables than the equivalent star schema. | No | Snowflake adds tables for dimension hierarchies. |

OneLake for both; Spark for lakes; snowflake adds tables.

📘 Source: [Explore analytical data stores](https://learn.microsoft.com/en-us/training/modules/examine-components-of-modern-data-warehouse/4-analytical-data-stores)

</details>

## 49. `lp4m1-049`

A pipeline copies data into a lake, a Databricks notebook processes a huge volume, and results load into a Fabric Warehouse. What does Learn say about this?

- **A.** Databricks writes CSV files alone
- **B.** Solutions can combine both services
- **C.** It's not allowed to mix Fabric and Databricks
- **D.** Fabric Warehouse can't accept loaded data

<details><summary>💡 Hint</summary>

The two platforms share open formats. Does a solution have to choose only one?

</details>

<details><summary>✅ Answer</summary>

**B.** Solutions can combine both services

- A: Databricks writes Delta tables.
- B: Correct. Learn gives this ELT example combining Databricks and a Fabric Warehouse.
- C: Learn shows them combined.
- D: Warehouses accept loaded data.

Combine services: ELT into the lake, Databricks processing, Fabric Warehouse.

📘 Source: [Explore analytical data stores](https://learn.microsoft.com/en-us/training/modules/examine-components-of-modern-data-warehouse/4-analytical-data-stores)

</details>

## 50. `lp4m1-050`

A team must analyze raw JSON logs, images and CSV files together, without enforcing a schema when the data is written. Which store fits best?

- **A.** An OLTP database
- **B.** A relational data warehouse
- **C.** A data lake of raw files
- **D.** A semantic model

<details><summary>💡 Hint</summary>

Mixed file types with no schema when written: structure is applied later.

</details>

<details><summary>✅ Answer</summary>

**C.** A data lake of raw files

- A: OLTP databases suit transactions.
- B: Warehouses use structured schemas.
- C: Correct. Lakes support mixed data types without schema enforcement on write.
- D: Semantic models sit on top of prepared data.

Any data, no schema on write → data lake.

📘 Source: [Explore analytical data stores](https://learn.microsoft.com/en-us/training/modules/examine-components-of-modern-data-warehouse/4-analytical-data-stores)

</details>

## 51. `lp4m1-051`

Match each requirement to the best analytical store.

Choices: **Fabric Warehouse** · **Fabric Lakehouse** · **Databricks SQL Warehouse**

- T-SQL with strong schema enforcement and many concurrent users in Fabric
- Notebooks, Spark and ML over semi-structured data in Fabric
- A dedicated SQL endpoint for BI tools over Databricks Delta tables

<details><summary>💡 Hint</summary>

T-SQL on structured data, files and tables together, or SQL analytics inside Databricks?

</details>

<details><summary>✅ Answer</summary>

- T-SQL with strong schema enforcement and many concurrent users in Fabric → **Fabric Warehouse**. Fabric Warehouse.
- Notebooks, Spark and ML over semi-structured data in Fabric → **Fabric Lakehouse**. Fabric Lakehouse.
- A dedicated SQL endpoint for BI tools over Databricks Delta tables → **Databricks SQL Warehouse**. Databricks SQL Warehouse.

Pick by platform and workload.

📘 Source: [Explore analytical data stores](https://learn.microsoft.com/en-us/training/modules/examine-components-of-modern-data-warehouse/4-analytical-data-stores)

</details>

## 52. `lp4m1-052`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| A data warehouse is a good choice when data fits a structured schema and you want to query it with SQL. | ☐ |
| Delta Lake tables can support both batch-loaded and streaming data sources. | ☐ |
| In a lakehouse, raw files are copied into a relational database before they can be queried. | ☐ |
| Azure Databricks gives every Delta table transaction support and versioning. | ☐ |

<details><summary>💡 Hint</summary>

In a lakehouse, data stays in files and tables sit on top of them.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| A data warehouse is a good choice when data fits a structured schema and you want to query it with SQL. | Yes | Learn says so. |
| Delta Lake tables can support both batch-loaded and streaming data sources. | Yes | Learn says so. |
| In a lakehouse, raw files are copied into a relational database before they can be queried. | No | Lake files are exposed as tables through a SQL analytics endpoint. |
| Azure Databricks gives every Delta table transaction support and versioning. | Yes | Learn says so. |

Warehouse for structured SQL; Delta supports batch and streaming; lakehouse queries files; Delta versioning.

📘 Source: [Explore analytical data stores](https://learn.microsoft.com/en-us/training/modules/examine-components-of-modern-data-warehouse/4-analytical-data-stores)

</details>

## 53. `lp4m1-053`

Why might an organization choose Azure Databricks as its analytical store? Which TWO reasons match Learn? (Select two.)

- **A.** It's the one service that supports SQL
- **B.** It removes the need for any storage
- **C.** Multicloud portability
- **D.** Code-first Spark workflows

<details><summary>✅ Answer</summary>

**C.** Multicloud portability  
**D.** Code-first Spark workflows

- A: Fabric and other services also support SQL.
- B: Data still needs storage (Delta Lake).
- C: Correct. Learn lists multicloud portability.
- D: Correct. Databricks suits code-first Spark workflows.

Databricks: Spark, multicloud, existing expertise.

📘 Source: [Explore analytical data stores](https://learn.microsoft.com/en-us/training/modules/examine-components-of-modern-data-warehouse/4-analytical-data-stores)

</details>

## 54. `lp4m1-054`

Learn says each of these services can be thought of as an analytical data store. What does it mean by that?

- **A.** They give a schema and query interface
- **B.** They're all OLTP databases underneath
- **C.** They keep their data in printed reports
- **D.** They each need a separate copy of all data

<details><summary>✅ Answer</summary>

**A.** They give a schema and query interface

- A: Correct. They provide a schema and interface for querying; often the data actually lives in a lake.
- B: They're analytical, not OLTP.
- C: Reports aren't storage.
- D: Learn notes data is often in a lake, processed by the service.

Analytical store = schema + query interface, often over lake data.

📘 Source: [Explore analytical data stores](https://learn.microsoft.com/en-us/training/modules/examine-components-of-modern-data-warehouse/4-analytical-data-stores)

</details>

## 55. `lp4m1-055`

A retailer wants monthly sales revenue by product for each store. Which warehouse design makes this aggregation easy?

- **A.** A key-value table keyed by receipt ID
- **B.** One separate table for each day of sales
- **C.** Separate JSON files for each paper receipt
- **D.** A fact table with product, store and time dimensions

<details><summary>💡 Hint</summary>

Revenue is the number. What are the three ways the question groups it?

</details>

<details><summary>✅ Answer</summary>

**D.** A fact table with product, store and time dimensions

- A: Key-value lookups don't aggregate well.
- B: A table per day makes aggregation harder.
- C: Receipt files need processing first.
- D: Correct. Facts aggregated by dimensions make this easy; it's Learn's example.

Facts + dimensions for easy aggregation.

📘 Source: [Explore analytical data stores](https://learn.microsoft.com/en-us/training/modules/examine-components-of-modern-data-warehouse/4-analytical-data-stores)

</details>

---

Part of **DP-900 Prep**, a free course by Aryan Tripathi · [aryantripathi.dev/dp-900](https://aryantripathi.dev/dp-900) · Practice questions written from the public Microsoft Learn course DP-900T00. Not real exam questions. Not affiliated with Microsoft.
