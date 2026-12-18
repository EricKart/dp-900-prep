# LP1 · M2: Explore data roles and services

> **Learning path 1:** Explore core data concepts · **Skill area 1:** Describe core data concepts (25–30%) · about 15 min on Microsoft Learn  
> Study it interactively at [aryantripathi.dev/dp-900](https://aryantripathi.dev/dp-900/lp-1/explore-roles-responsibilities-world-of-data)

Who does what with data, and which Azure service do they reach for? You'll learn the job roles the exam names and get a first map of the Azure data services.

**In this lesson**

1. [Explore job roles in the world of data](#explore-job-roles-in-the-world-of-data)
2. [Identify data services](#identify-data-services)

## Explore job roles in the world of data

📘 Microsoft Learn: [Explore job roles in the world of data](https://learn.microsoft.com/en-us/training/modules/explore-roles-responsibilities-world-of-data/2-explore-job-roles)

Picture a restaurant. The **DBA** runs the pantry: keeps it stocked, locked and backed up. The **data engineer** builds the supply chain that brings and cleans ingredients. The **data analyst** plates the dishes customers see (reports). The **AI engineer** adds the smart waiter that answers questions.

```mermaid
---
title: Who does what?
---
flowchart LR
    DBA["Database administrator<br/>availability, security,<br/>backups, performance"] --> DE["Data engineer<br/>pipelines, cleaning,<br/>stores for analysis"]
    DE --> DA["Data analyst<br/>models, reports,<br/>insights"]
    DE --> AI["AI engineer<br/>AI models and<br/>solutions in apps"]
    DA --> B["Business decisions"]
```

**Key facts**

- **Database administrators (DBAs)** manage databases: assign **permissions**, store **backups**, and **restore** data after a failure.
- DBAs are responsible for **design, implementation, maintenance and operations** of on-premises and cloud databases, overall **availability and performance**, **backup and recovery plans**, and **security**: granting or denying access.
- **Data engineers** manage infrastructure and processes for **data integration**: data cleaning, identifying data **governance rules**, and **pipelines** that transfer and transform data.
- Data engineers design **ingestion pipelines**, **cleansing and transformation** activities and **analytical data stores**; ensure **data privacy** from on-premises to cloud; and **manage and monitor pipelines**.
- **Data analysts** explore and analyze data to create **visualizations and charts** for informed decisions: identify **trends and relationships**, build **analytical models**, and turn raw data into **insights** based on business requirements.
- **AI engineers** build and integrate **AI-powered features**, working with **large language models (LLMs)**, ML pipelines and data sources for scenarios such as **chat-over-your-data**, content generation and automated classification. They use **Microsoft Foundry**.
- One person can perform **multiple roles**. Other roles exist too, such as **data scientist** and **data architect**.
- AI tools assist every role (troubleshooting queries, generating transformation code, suggesting visuals), alongside human judgment.

| Role | Main focus | Typical task |
|---|---|---|
| Database administrator | Databases: availability, security, backup | Grant access; restore after a failure |
| Data engineer | Integration pipelines and analytical stores | Build a pipeline from a database to a warehouse |
| Data analyst | Insights, models, visualizations | Build a report showing sales trends |
| AI engineer | AI features with LLMs and data | Build a chat-over-your-data app in Microsoft Foundry |

> [!WARNING]
> **Exam traps**
>
> - Backups, restores and permissions → **DBA**. Pipelines and data cleansing → **data engineer**.
> - Reports and visualizations → **data analyst**.
> - LLM-powered features with Microsoft Foundry → **AI engineer**.

## Identify data services

📘 Microsoft Learn: [Identify data services](https://learn.microsoft.com/en-us/training/modules/explore-roles-responsibilities-world-of-data/3-data-services)

### Data services: Azure SQL, open-source databases, Cosmos DB and Storage

Azure's operational data services are **different kinds of storerooms**: Azure SQL for neat **relational shelves**, MySQL and PostgreSQL for **open-source shelves**, Cosmos DB for a **global warehouse of flexible boxes**, and Azure Storage for **files, shares and quick key-value lockers**.

```mermaid
---
title: First map of the data services
---
flowchart LR
    Q{"What is the job?"}
    Q -->|"Run an app on SQL"| S["Azure SQL, or Azure Database<br/>for PostgreSQL or MySQL"]
    Q -->|"Run an app on NoSQL"| C["Azure Cosmos DB"]
    Q -->|"Keep files"| B["Azure Storage"]
    Q -->|"Analytics in one<br/>SaaS platform"| F["Microsoft Fabric"]
    Q -->|"Analytics with Spark<br/>across clouds"| D["Azure Databricks"]
    Q -->|"Find and govern data"| P["Microsoft Purview"]
```

**Key facts**

- **PaaS**: Microsoft manages infrastructure (servers, patching, backups); you focus on data and apps. **SaaS**: the entire product is a ready-to-use service.
- **Azure SQL**: a family of relational solutions on the **SQL Server engine**: **Azure SQL Database** (fully managed PaaS), **Azure SQL Managed Instance** (hosted SQL Server instance, more flexible configuration but more admin responsibility), **Azure SQL VM** (SQL Server on a VM, maximum configurability, full management responsibility).
- DBAs provision and manage Azure SQL for **line of business** apps; engineers use it as a **source** for ETL; analysts may query it directly for reports.
- **Copilot in Azure** can help generate **T-SQL** and troubleshoot Azure SQL Database using natural language.
- **Azure Database for MySQL**: simple open-source DBMS, common in **LAMP** stack apps. **Azure Database for PostgreSQL**: **hybrid relational-object** database that can store **custom data types**.
- **Azure Cosmos DB**: **global-scale NoSQL** database supporting multiple **APIs**: JSON documents, key-value, column-families and graphs. Often managed by **software developers** as part of the app architecture.
- **Azure Storage**: **blob containers** (binary files), **file shares** (network shares), **tables** (key-value for fast reads and writes). Data engineers host **data lakes** on blob storage with a **hierarchical namespace**.

| Azure SQL option | Management | Flexibility |
|---|---|---|
| Azure SQL Database | Fully managed PaaS | Least configuration needed |
| Azure SQL Managed Instance | Automated maintenance, more admin than SQL DB | More flexible configuration |
| Azure SQL VM | Full management responsibility | Maximum configurability |

> [!WARNING]
> **Exam traps**
>
> - Most control and most work → **SQL on a VM**. Least work → **Azure SQL Database**.
> - **LAMP** → MySQL. **Custom data types / relational-object** → PostgreSQL.
> - Cosmos DB is **NoSQL** with multiple APIs; Azure SQL is relational.

### Data services: Data Factory, Fabric, Power BI, Databricks, Stream Analytics, Data Explorer, Purview, Foundry

Analytics services are the **factory line**: Data Factory **moves** data, Databricks and Fabric **process and store** it, Stream Analytics and Data Explorer handle **live and log data**, Power BI **shows** it, Purview **catalogs and governs** it, and Foundry builds the **AI** on top.

**Key facts**

- **Azure Data Factory**: define and **schedule pipelines** to transfer and transform data; used by data engineers for **ETL**. **Fabric Data Factory** is the next generation, built into Fabric and working with **OneLake**.
- **Microsoft Fabric**: unified **SaaS** analytics platform: data engineering, warehousing, real-time analytics, data science and Power BI in one browser workspace on **OneLake**. You don't manage servers or clusters. Includes **Copilot**.
- Fabric capabilities: Data Factory, **Lakehouse**, **Warehouse**, data science, **Real-Time Intelligence**, **Power BI**, databases (SQL database and Cosmos DB in Fabric), governance.
- **Fabric IQ** (preview): builds on OneLake and Power BI semantic models so people, tools and **AI agents share the same definitions** for concepts like Customer or Order.
- **Power BI**: BI and visualization platform for **interactive reports and dashboards**; standalone or built into Fabric, where it connects through **semantic models**. AI features can generate **DAX measures** and narratives.
- **Azure Databricks**: cloud analytics on **Apache Spark**, for large-scale engineering, data science and SQL analytics over **Delta Lake**; for **code-first Spark and notebook** workflows.
- **Azure Stream Analytics**: real-time stream processing: input → **query** → output.
- **Azure Data Explorer**: fully managed, high-performance querying of **log and telemetry** data with a **timestamp** (logs, IoT).
- **Microsoft Purview**: enterprise-wide **governance and discoverability**: a **map of your data** and **data lineage**.
- **Microsoft Foundry**: unified Azure **PaaS for enterprise AI**: tools, model access and infrastructure for chat-over-your-data, multi-agent workflows and AI pipelines.

| Service | Use it for |
|---|---|
| Azure Data Factory / Fabric Data Factory | Scheduled pipelines to transfer and transform data (ETL) |
| Microsoft Fabric | All-in-one SaaS analytics on OneLake |
| Power BI | Interactive reports and dashboards |
| Azure Databricks | Code-first Spark and notebooks on Delta Lake |
| Azure Stream Analytics | Real-time stream queries: input → query → output |
| Azure Data Explorer | Fast queries over timestamped log and telemetry data |
| Microsoft Purview | Data map, lineage, governance |
| Microsoft Foundry | Build, test and deploy AI solutions |

> [!WARNING]
> **Exam traps**
>
> - Fabric is **SaaS** on **OneLake**; no servers or clusters to manage.
> - Logs and IoT telemetry with timestamps → **Azure Data Explorer**.
> - Lineage and a data map → **Purview**. Pipelines → **Data Factory**.

## Check yourself

- **Practice questions:** [lp1m2 on GitHub](../../practice/lp1m2.md), or [on the site](https://aryantripathi.dev/dp-900/lp-1/explore-roles-responsibilities-world-of-data/practice) with hints and saved progress
- **Cheat sheet:** [Learning path 1](../cheatsheets/lp1.md)
- **Hands-on lab:** [lp1-formats-and-acid](../../labs/lp1-formats-and-acid/README.md)

---

Part of **DP-900 Prep**, a free course by Aryan Tripathi · [aryantripathi.dev/dp-900](https://aryantripathi.dev/dp-900) · Written from the public Microsoft Learn course DP-900T00. Not affiliated with Microsoft.
