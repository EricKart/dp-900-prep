# Practice: LP1 · M2 Explore data roles and services

> 55 questions · try each one before opening the hint, then the answer · [lesson](../content/lessons/lp1m2.md) · [interactive version](https://aryantripathi.dev/dp-900/lp-1/explore-roles-responsibilities-world-of-data)

## 1. `lp1m2-001`

A database fails overnight, and someone must restore it from a backup and check who has access. Which role is responsible?

- **A.** Database administrator
- **B.** Data pipeline engineer
- **C.** Business data analyst
- **D.** AI solutions engineer

<details><summary>💡 Hint</summary>

Backups, restores and access control are the core duties of one role.

</details>

<details><summary>✅ Answer</summary>

**A.** Database administrator

- A: Correct. DBAs store backups, restore data after a failure and assign permissions.
- B: Data engineers build pipelines; restoring backups and checking access are DBA tasks.
- C: Data analysts explore data and build visualizations.
- D: AI engineers build AI-powered features.

Backups, restores and permissions → database administrator.

📘 Source: [Explore job roles in the world of data](https://learn.microsoft.com/en-us/training/modules/explore-roles-responsibilities-world-of-data/2-explore-job-roles)

</details>

## 2. `lp1m2-002`

A company needs pipelines that move and transform data from transactional systems into a data warehouse. Which role builds them?

- **A.** Data analyst
- **B.** Database administrator
- **C.** Data engineer
- **D.** Business user

<details><summary>✅ Answer</summary>

**C.** Data engineer

- A: Data analysts create insights and visualizations from prepared data.
- B: DBAs manage the databases themselves.
- C: Correct. Data engineers implement pipelines to transfer and transform data between systems.
- D: Business users consume reports.

Pipelines and data integration → data engineer.

📘 Source: [Explore job roles in the world of data](https://learn.microsoft.com/en-us/training/modules/explore-roles-responsibilities-world-of-data/2-explore-job-roles)

</details>

## 3. `lp1m2-003`

A sales director wants interactive charts showing which regions are growing. Which role typically builds them?

- **A.** AI engineer
- **B.** Database administrator
- **C.** Data engineer
- **D.** Data analyst

<details><summary>✅ Answer</summary>

**D.** Data analyst

- A: AI engineers build AI features.
- B: DBAs manage databases.
- C: Data engineers build pipelines and data stores.
- D: Correct. Data analysts create visualizations and charts that enable informed decisions.

Charts and reports for decisions → data analyst.

📘 Source: [Explore job roles in the world of data](https://learn.microsoft.com/en-us/training/modules/explore-roles-responsibilities-world-of-data/2-explore-job-roles)

</details>

## 4. `lp1m2-004`

A company wants a chat assistant that answers employees' questions over company data using a large language model. Which role builds it?

- **A.** AI engineer
- **B.** Data engineer
- **C.** Database administrator
- **D.** Data analyst

<details><summary>💡 Hint</summary>

Building applications on language models is a newer role than the others.

</details>

<details><summary>✅ Answer</summary>

**A.** AI engineer

- A: Correct. AI engineers build AI-powered features with LLMs, such as chat-over-your-data.
- B: Engineers prepare data; AI engineers build the AI feature.
- C: DBAs manage databases.
- D: Analysts build reports and models.

LLM features like chat-over-your-data → AI engineer.

📘 Source: [Explore job roles in the world of data](https://learn.microsoft.com/en-us/training/modules/explore-roles-responsibilities-world-of-data/2-explore-job-roles)

</details>

## 5. `lp1m2-005`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Database administrators grant or deny users access to data. | ☐ |
| Data analysts are mainly responsible for restoring databases after failures. | ☐ |
| The same person might perform more than one data role. | ☐ |

<details><summary>💡 Hint</summary>

Restoring databases and analysing data are different jobs, though in small teams one person may do both.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Database administrators grant or deny users access to data. | Yes | DBAs manage security and privileges. |
| Data analysts are mainly responsible for restoring databases after failures. | No | Restoring databases is a DBA task. |
| The same person might perform more than one data role. | Yes | Learn says so. |

Roles describe tasks; one person can do several.

📘 Source: [Explore job roles in the world of data](https://learn.microsoft.com/en-us/training/modules/explore-roles-responsibilities-world-of-data/2-explore-job-roles)

</details>

## 6. `lp1m2-006`

Which platform does Learn say AI engineers use to build, test and deploy AI solutions?

- **A.** Azure Files
- **B.** Microsoft Foundry
- **C.** Azure Table storage
- **D.** Microsoft Purview

<details><summary>✅ Answer</summary>

**B.** Microsoft Foundry

- A: Azure Files provides file shares.
- B: Correct. Microsoft Foundry provides the tools and platform AI engineers use.
- C: Table storage is a key-value store.
- D: Purview is for data governance.

AI solutions → Microsoft Foundry.

📘 Source: [Explore job roles in the world of data](https://learn.microsoft.com/en-us/training/modules/explore-roles-responsibilities-world-of-data/2-explore-job-roles)

</details>

## 7. `lp1m2-007`

A recruiter asks which TWO tasks belong to a database administrator. (Select two.)

- **A.** Assign permissions to users
- **B.** Build LLM-powered chat features
- **C.** Store backup copies of data
- **D.** Design report visuals for executives

<details><summary>💡 Hint</summary>

This role protects the database: recovery and permissions.

</details>

<details><summary>✅ Answer</summary>

**A.** Assign permissions to users  
**C.** Store backup copies of data

- A: Correct. DBAs assign permissions.
- B: LLM features are an AI engineer task.
- C: Correct. DBAs store backups and restore data.
- D: Report visuals are a data analyst task.

DBA: backups, restores, permissions, availability, performance.

📘 Source: [Explore job roles in the world of data](https://learn.microsoft.com/en-us/training/modules/explore-roles-responsibilities-world-of-data/2-explore-job-roles)

</details>

## 8. `lp1m2-008`

A team must make sure data stays private as it moves from on-premises systems into cloud data stores, and that nightly loads run as expected. Which role owns this?

- **A.** AI engineer
- **B.** Database administrator
- **C.** Data analyst
- **D.** Data engineer

<details><summary>✅ Answer</summary>

**D.** Data engineer

- A: AI engineers build AI features.
- B: DBAs focus on the databases, not cross-system pipelines.
- C: Analysts turn data into insights.
- D: Correct. Data engineers ensure data privacy across on-premises and cloud, and manage and monitor pipelines.

Privacy across the data flow + pipeline monitoring → data engineer.

📘 Source: [Explore job roles in the world of data](https://learn.microsoft.com/en-us/training/modules/explore-roles-responsibilities-world-of-data/2-explore-job-roles)

</details>

## 9. `lp1m2-009`

Match each task to the role that typically owns it.

Choices: **Database administrator** · **Data engineer** · **Data analyst** · **AI engineer**

- Create a backup and recovery plan for a natural disaster
- Apply data cleaning routines in a pipeline
- Find trends and relationships for a business report
- Add automated classification with an LLM

<details><summary>✅ Answer</summary>

- Create a backup and recovery plan for a natural disaster → **Database administrator**. Backup and recovery plans are a DBA responsibility.
- Apply data cleaning routines in a pipeline → **Data engineer**. Cleansing in pipelines is data engineering.
- Find trends and relationships for a business report → **Data analyst**. Exploring data for trends is the analyst's job.
- Add automated classification with an LLM → **AI engineer**. LLM-powered features are built by AI engineers.

DBA → databases; engineer → pipelines; analyst → insights; AI engineer → AI features.

📘 Source: [Explore job roles in the world of data](https://learn.microsoft.com/en-us/training/modules/explore-roles-responsibilities-world-of-data/2-explore-job-roles)

</details>

## 10. `lp1m2-010`

In a small company, one person provisions a transactional database and then builds a pipeline to copy its data into a warehouse. What does Learn say about this?

- **A.** One person can perform multiple roles
- **B.** Pipelines are built by DBAs alone
- **C.** This breaks the definition of data roles
- **D.** A data analyst is the one who does both

<details><summary>💡 Hint</summary>

Job titles describe responsibilities, not people. Can responsibilities be combined?

</details>

<details><summary>✅ Answer</summary>

**A.** One person can perform multiple roles

- A: Correct. Learn: the same person might act as a DBA, then as a data engineer.
- B: Pipelines are typically data engineering work.
- C: Roles describe tasks, so one person can do several.
- D: Analysts focus on insights, not provisioning or pipelines.

Roles are sets of tasks; one person can wear several hats.

📘 Source: [Explore job roles in the world of data](https://learn.microsoft.com/en-us/training/modules/explore-roles-responsibilities-world-of-data/2-explore-job-roles)

</details>

## 11. `lp1m2-011`

Which responsibility does Learn give to the data analyst?

- **A.** Designing and building analytical models
- **B.** Implementing ingestion pipelines
- **C.** Granting user privileges on tables
- **D.** Restoring a failed database server

<details><summary>💡 Hint</summary>

Analysts turn data into insight. Which task is about shaping data for analysis?

</details>

<details><summary>✅ Answer</summary>

**A.** Designing and building analytical models

- A: Correct. Analysts design and build analytical models and enable reports and visualizations.
- B: Ingestion pipelines are a data engineer task.
- C: Granting privileges is a DBA task.
- D: Restoring databases is a DBA task.

Analyst: explore data, build analytical models, reports and visualizations.

📘 Source: [Explore job roles in the world of data](https://learn.microsoft.com/en-us/training/modules/explore-roles-responsibilities-world-of-data/2-explore-job-roles)

</details>

## 12. `lp1m2-012`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Data engineers identify data governance rules. | ☐ |
| AI engineers mainly restore database backups. | ☐ |
| Data scientists and data architects are among the four key roles described in this unit. | ☐ |
| A DBA is responsible for the overall availability and performance of databases. | ☐ |

<details><summary>💡 Hint</summary>

Learn's four roles are DBA, data engineer, data analyst and one that works with AI.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Data engineers identify data governance rules. | Yes | Learn lists governance rules among data engineer tasks. |
| AI engineers mainly restore database backups. | No | Backups are a DBA task. AI engineers work with large language models. |
| Data scientists and data architects are among the four key roles described in this unit. | No | Learn mentions them as additional roles not described in detail. |
| A DBA is responsible for the overall availability and performance of databases. | Yes | That's part of the DBA role. |

Engineers and governance; AI engineers and LLMs; other roles exist.

📘 Source: [Explore job roles in the world of data](https://learn.microsoft.com/en-us/training/modules/explore-roles-responsibilities-world-of-data/2-explore-job-roles)

</details>

## 13. `lp1m2-013`

An AI engineer needs clean, prepared data for a chat-over-your-data app. Who does Learn say AI engineers collaborate with to access and prepare it?

- **A.** Help desk staff
- **B.** Data engineers
- **C.** Database designers
- **D.** Network engineers

<details><summary>💡 Hint</summary>

Who builds the pipelines that clean and prepare data?

</details>

<details><summary>✅ Answer</summary>

**B.** Data engineers

- A: Help desk staff aren't mentioned.
- B: Correct. AI engineers collaborate closely with data engineers to access and prepare data.
- C: Database designer isn't a role in this unit.
- D: Network engineers aren't mentioned.

AI engineers + data engineers (data) + data analysts (insights in reports).

📘 Source: [Explore job roles in the world of data](https://learn.microsoft.com/en-us/training/modules/explore-roles-responsibilities-world-of-data/2-explore-job-roles)

</details>

## 14. `lp1m2-014`

A hiring manager is writing a data engineer job description. Which TWO responsibilities from Learn belong in it? (Select two.)

- **A.** Design ingestion and transformation pipelines
- **B.** Manage and monitor pipeline loads
- **C.** Approve the company's annual IT budget
- **D.** Design report layouts for each department

<details><summary>💡 Hint</summary>

This role moves and prepares data, then keeps that process running.

</details>

<details><summary>✅ Answer</summary>

**A.** Design ingestion and transformation pipelines  
**B.** Manage and monitor pipeline loads

- A: Correct. Data engineers design ingestion pipelines, cleansing and transformation.
- B: Correct. They own management and monitoring of pipelines.
- C: Budget approval isn't a data role task.
- D: Report layouts are analyst work.

Data engineer: pipelines, transformation, analytical stores, privacy, monitoring.

📘 Source: [Explore job roles in the world of data](https://learn.microsoft.com/en-us/training/modules/explore-roles-responsibilities-world-of-data/2-explore-job-roles)

</details>

## 15. `lp1m2-015`

A company's reports are slow because the database is poorly tuned, and an auditor finds that too many users have write access. Which role should fix both?

- **A.** Business data analyst
- **B.** Database administrator
- **C.** AI solutions engineer
- **D.** Research data scientist

<details><summary>💡 Hint</summary>

Tuning the database and controlling who can write both belong to the role that looks after the database itself.

</details>

<details><summary>✅ Answer</summary>

**B.** Database administrator

- A: Analysts build reports but don't tune databases or manage privileges.
- B: Correct. DBAs handle performance and optimization, and grant or deny access.
- C: AI engineers build AI features.
- D: Data scientists aren't responsible for database tuning or access.

Performance + security of the database → DBA.

📘 Source: [Explore job roles in the world of data](https://learn.microsoft.com/en-us/training/modules/explore-roles-responsibilities-world-of-data/2-explore-job-roles)

</details>

## 16. `lp1m2-016`

Match each AI-assisted activity to the role Learn describes it for.

Choices: **Database administrator** · **Data engineer** · **Data analyst** · **AI engineer**

- Troubleshoot database performance and draft queries in natural language
- Generate transformation code for a pipeline
- Summarize reports and suggest visualizations
- Generate code and explain model behavior while building AI apps

<details><summary>💡 Hint</summary>

Tuning a database, building pipelines, making reports, or creating AI apps? Match the activity to the daily work.

</details>

<details><summary>✅ Answer</summary>

- Troubleshoot database performance and draft queries in natural language → **Database administrator**. Learn: AI tools help DBAs troubleshoot performance and draft queries.
- Generate transformation code for a pipeline → **Data engineer**. Learn: AI tools help data engineers generate transformation code.
- Summarize reports and suggest visualizations → **Data analyst**. Learn: AI tools help analysts summarize reports and suggest visuals.
- Generate code and explain model behavior while building AI apps → **AI engineer**. Learn: AI assistance is central to the AI engineer's work.

Every role uses AI tools, alongside human judgment.

📘 Source: [Explore job roles in the world of data](https://learn.microsoft.com/en-us/training/modules/explore-roles-responsibilities-world-of-data/2-explore-job-roles)

</details>

## 17. `lp1m2-017`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| With AI tools, data engineers no longer make architectural decisions. | ☐ |
| Data analysts are mainly responsible for building ingestion pipelines. | ☐ |
| Responsible deployment of AI systems remains a human responsibility. | ☐ |
| AI engineers collaborate with data analysts to surface AI insights in reports. | ☐ |

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| With AI tools, data engineers no longer make architectural decisions. | No | Learn: AI assists alongside the architectural decisions and judgment the role requires. |
| Data analysts are mainly responsible for building ingestion pipelines. | No | Pipelines are data engineering. Analysts turn data into insights based on business requirements. |
| Responsible deployment of AI systems remains a human responsibility. | Yes | Learn says design, evaluation and responsible deployment stay human. |
| AI engineers collaborate with data analysts to surface AI insights in reports. | Yes | Learn says so. |

AI assists; humans keep judgment and responsibility.

📘 Source: [Explore job roles in the world of data](https://learn.microsoft.com/en-us/training/modules/explore-roles-responsibilities-world-of-data/2-explore-job-roles)

</details>

## 18. `lp1m2-018`

A retailer has these tasks: (1) keep the order database available 24/7, (2) move order data nightly into a lakehouse, (3) build a weekly sales dashboard. Which roles match, in order?

- **A.** DBA, data engineer, data analyst
- **B.** Data engineer, data analyst, DBA
- **C.** Data analyst, DBA, data engineer
- **D.** AI engineer, DBA, data analyst

<details><summary>💡 Hint</summary>

Availability first, then movement, then insight. Name the role for each task in order.

</details>

<details><summary>✅ Answer</summary>

**A.** DBA, data engineer, data analyst

- A: Correct. Availability → DBA; nightly data movement → data engineer; dashboard → data analyst.
- B: The order is wrong: engineers don't own database availability.
- C: The order is wrong: analysts don't own database availability.
- D: AI engineers build AI features, not database availability.

Availability → DBA; pipelines → engineer; dashboards → analyst.

📘 Source: [Explore job roles in the world of data](https://learn.microsoft.com/en-us/training/modules/explore-roles-responsibilities-world-of-data/2-explore-job-roles)

</details>

## 19. `lp1m2-019`

Which TWO statements about data roles are true according to Learn? (Select two.)

- **A.** Organizations may name roles differently
- **B.** Data analysts manage database backups
- **C.** Software developers often work with data too
- **D.** Each person can hold one data role at most

<details><summary>💡 Hint</summary>

One statement is about job titles; the other is about a role outside the data team.

</details>

<details><summary>✅ Answer</summary>

**A.** Organizations may name roles differently  
**C.** Software developers often work with data too

- A: Correct. Your organization may define roles differently or give them different names.
- B: Backups are a DBA task.
- C: Correct. Learn mentions application developers and software engineers also work with data.
- D: One person can perform multiple roles.

Role names vary, roles can overlap, and many professionals work with data.

📘 Source: [Explore job roles in the world of data](https://learn.microsoft.com/en-us/training/modules/explore-roles-responsibilities-world-of-data/2-explore-job-roles)

</details>

## 20. `lp1m2-020`

Which role does Learn say enables businesses to maximize the value of their data assets?

- **A.** Data engineer
- **B.** Database administrator
- **C.** Data analyst
- **D.** AI engineer

<details><summary>💡 Hint</summary>

This role helps the business understand its data through reports and models.

</details>

<details><summary>✅ Answer</summary>

**C.** Data analyst

- A: Engineers build pipelines and stores.
- B: DBAs focus on databases' availability and security.
- C: Correct. A data analyst enables businesses to maximize the value of their data assets.
- D: AI engineers build AI features.

Maximize the value of data assets → data analyst.

📘 Source: [Explore job roles in the world of data](https://learn.microsoft.com/en-us/training/modules/explore-roles-responsibilities-world-of-data/2-explore-job-roles)

</details>

## 21. `lp1m2-021`

A team wants a fully managed relational database where Microsoft handles servers, patching and backups. Which Azure SQL option fits?

- **A.** Azure Cosmos DB
- **B.** Azure Table storage
- **C.** Azure SQL Database
- **D.** Azure SQL VM

<details><summary>💡 Hint</summary>

Relational and fully managed. Rule out NoSQL services and anything with a VM.

</details>

<details><summary>✅ Answer</summary>

**C.** Azure SQL Database

- A: Cosmos DB is NoSQL, not relational.
- B: Table storage is key-value, not relational.
- C: Correct. Azure SQL Database is a fully managed PaaS database.
- D: SQL on a VM gives you full management responsibility.

Fully managed relational PaaS → Azure SQL Database.

📘 Source: [Identify data services](https://learn.microsoft.com/en-us/training/modules/explore-roles-responsibilities-world-of-data/3-data-services)

</details>

## 22. `lp1m2-022`

A web app runs on a Linux, Apache, MySQL and PHP (LAMP) stack. Which managed Azure database service fits its database?

- **A.** Azure Files
- **B.** Azure Cosmos DB
- **C.** Azure SQL Managed Instance
- **D.** Azure Database for MySQL

<details><summary>💡 Hint</summary>

One letter in LAMP names the database.

</details>

<details><summary>✅ Answer</summary>

**D.** Azure Database for MySQL

- A: Azure Files provides file shares.
- B: Cosmos DB is a NoSQL database.
- C: Managed Instance runs SQL Server, not MySQL.
- D: Correct. Azure Database for MySQL is commonly used in LAMP stack apps.

LAMP → MySQL.

📘 Source: [Identify data services](https://learn.microsoft.com/en-us/training/modules/explore-roles-responsibilities-world-of-data/3-data-services)

</details>

## 23. `lp1m2-023`

A global app needs a NoSQL database that can store JSON documents, key-value pairs, column families or graphs. Which service fits?

- **A.** Azure Data Factory
- **B.** Azure SQL Database
- **C.** Azure Database for MySQL
- **D.** Azure Cosmos DB

<details><summary>✅ Answer</summary>

**D.** Azure Cosmos DB

- A: Data Factory builds pipelines.
- B: Azure SQL Database is relational.
- C: MySQL is relational.
- D: Correct. Cosmos DB is global-scale NoSQL with multiple APIs.

Global NoSQL, many data models → Cosmos DB.

📘 Source: [Identify data services](https://learn.microsoft.com/en-us/training/modules/explore-roles-responsibilities-world-of-data/3-data-services)

</details>

## 24. `lp1m2-024`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Azure SQL is based on the Microsoft SQL Server database engine. | ☐ |
| Azure Storage can't host network file shares. | ☐ |
| PaaS means you install and patch the servers yourself. | ☐ |

<details><summary>💡 Hint</summary>

PaaS takes away server work. Azure Storage offers blobs, tables and one more kind of storage.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Azure SQL is based on the Microsoft SQL Server database engine. | Yes | Learn says so. |
| Azure Storage can't host network file shares. | No | File shares are one of the Azure Storage options. |
| PaaS means you install and patch the servers yourself. | No | With PaaS, Microsoft manages servers, patching and backups. |

Azure SQL = SQL Server engine; Storage has file shares; PaaS is managed.

📘 Source: [Identify data services](https://learn.microsoft.com/en-us/training/modules/explore-roles-responsibilities-world-of-data/3-data-services)

</details>

## 25. `lp1m2-025`

An app needs key-value storage to read and write simple values quickly, inside Azure Storage. Which option fits?

- **A.** File shares
- **B.** Tables (key-value)
- **C.** Queues of documents
- **D.** Blob containers

<details><summary>💡 Hint</summary>

Simple key lookups inside Azure Storage: not large files and not network shares.

</details>

<details><summary>✅ Answer</summary>

**B.** Tables (key-value)

- A: File shares are network shares.
- B: Correct. Azure Storage tables are key-value storage for fast reads and writes.
- C: Learn lists blobs, file shares and tables for this unit.
- D: Blob containers store binary files.

Fast key-value in Azure Storage → tables.

📘 Source: [Identify data services](https://learn.microsoft.com/en-us/training/modules/explore-roles-responsibilities-world-of-data/3-data-services)

</details>

## 26. `lp1m2-026`

A company wants more flexible SQL Server configuration than Azure SQL Database offers, with automated maintenance, and accepts more admin responsibility. Which option fits?

- **A.** Azure SQL Managed Instance
- **B.** Azure SQL Database (single)
- **C.** Azure Table storage (NoSQL)
- **D.** Azure Cosmos DB for NoSQL

<details><summary>💡 Hint</summary>

It sits between a single PaaS database and a full VM.

</details>

<details><summary>✅ Answer</summary>

**A.** Azure SQL Managed Instance

- A: Correct. Managed Instance is a hosted SQL Server instance with automated maintenance and more flexible configuration.
- B: SQL Database is the most managed, least configurable option.
- C: Table storage is key-value.
- D: Cosmos DB is NoSQL.

More flexibility than SQL DB, still automated maintenance → Managed Instance.

📘 Source: [Identify data services](https://learn.microsoft.com/en-us/training/modules/explore-roles-responsibilities-world-of-data/3-data-services)

</details>

## 27. `lp1m2-027`

An app needs a relational database that can also store custom data types with their own non-relational properties. Which service fits?

- **A.** Azure Database for PostgreSQL
- **B.** Azure Table storage
- **C.** Azure Files
- **D.** Azure Database for MySQL

<details><summary>💡 Hint</summary>

Of the two open-source engines, one is known as a relational-object hybrid.

</details>

<details><summary>✅ Answer</summary>

**A.** Azure Database for PostgreSQL

- A: Correct. PostgreSQL is a hybrid relational-object database that supports custom data types.
- B: Table storage is key-value.
- C: Azure Files is file shares.
- D: MySQL is a simple open-source relational DBMS.

Relational + custom data types → PostgreSQL.

📘 Source: [Identify data services](https://learn.microsoft.com/en-us/training/modules/explore-roles-responsibilities-world-of-data/3-data-services)

</details>

## 28. `lp1m2-028`

Match each Azure SQL option to its description.

Choices: **Azure SQL Database** · **Azure SQL Managed Instance** · **Azure SQL VM**

- Fully managed PaaS database
- Hosted SQL Server instance with automated maintenance and flexible configuration
- SQL Server installed on a virtual machine, with full management responsibility

<details><summary>✅ Answer</summary>

- Fully managed PaaS database → **Azure SQL Database**. SQL Database is fully managed PaaS.
- Hosted SQL Server instance with automated maintenance and flexible configuration → **Azure SQL Managed Instance**. That's Managed Instance.
- SQL Server installed on a virtual machine, with full management responsibility → **Azure SQL VM**. That's SQL on a VM.

Database → Managed Instance → VM: more control, more responsibility.

📘 Source: [Identify data services](https://learn.microsoft.com/en-us/training/modules/explore-roles-responsibilities-world-of-data/3-data-services)

</details>

## 29. `lp1m2-029`

A data engineering team wants to host a data lake in Azure Storage, with files organized in folders like a distributed file system. What does Learn say they use?

- **A.** Azure Cosmos DB with the graph API
- **B.** Azure Storage tables (key-value)
- **C.** Azure SQL Managed Instance
- **D.** Blob storage with a hierarchical namespace

<details><summary>💡 Hint</summary>

A data lake is built on object storage. Which setting adds real folders to it?

</details>

<details><summary>✅ Answer</summary>

**D.** Blob storage with a hierarchical namespace

- A: The graph API is for graph data.
- B: Tables are key-value storage.
- C: Managed Instance is a relational database.
- D: Correct. Data lakes are hosted on blob storage with a hierarchical namespace.

Data lake on Azure Storage → blobs + hierarchical namespace.

📘 Source: [Identify data services](https://learn.microsoft.com/en-us/training/modules/explore-roles-responsibilities-world-of-data/3-data-services)

</details>

## 30. `lp1m2-030`

A DBA asks how different roles use Azure SQL. Which TWO statements match Learn? (Select two.)

- **A.** Engineers use it as an ETL source
- **B.** Analysts can't query it directly
- **C.** DBAs manage it for LOB apps
- **D.** It's a NoSQL document store

<details><summary>💡 Hint</summary>

One role looks after the databases that run business apps. The other role reads from them to feed pipelines.

</details>

<details><summary>✅ Answer</summary>

**A.** Engineers use it as an ETL source  
**C.** DBAs manage it for LOB apps

- A: Correct. Engineers use Azure SQL as a source for ETL.
- B: Analysts may query Azure SQL directly to create reports.
- C: Correct. DBAs provision and manage Azure SQL for LOB apps.
- D: Azure SQL is relational.

DBA manages, engineer extracts, analyst may query.

📘 Source: [Identify data services](https://learn.microsoft.com/en-us/training/modules/explore-roles-responsibilities-world-of-data/3-data-services)

</details>

## 31. `lp1m2-031`

A company must run an old app that needs OS-level access and full control of the SQL Server installation. Which option fits, and what's the trade-off?

- **A.** Azure SQL VM, with full management responsibility
- **B.** Azure Cosmos DB, with global scale
- **C.** Azure SQL Database, with no admin work
- **D.** Azure Table storage, with fast lookups

<details><summary>💡 Hint</summary>

OS access is only possible on a server you control. What do you accept in return?

</details>

<details><summary>✅ Answer</summary>

**A.** Azure SQL VM, with full management responsibility

- A: Correct. A VM gives maximum configurability, but you take full management responsibility.
- B: Cosmos DB is NoSQL, not SQL Server.
- C: SQL Database is fully managed but less configurable.
- D: Table storage is key-value, not SQL Server.

Maximum control → SQL on a VM, with full responsibility.

📘 Source: [Identify data services](https://learn.microsoft.com/en-us/training/modules/explore-roles-responsibilities-world-of-data/3-data-services)

</details>

## 32. `lp1m2-032`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Copilot in Azure can help generate T-SQL queries for Azure SQL Database. | ☐ |
| Cosmos DB storage is often managed by software developers as part of the app architecture. | ☐ |
| Azure SQL Managed Instance gives less configuration flexibility than Azure SQL Database. | ☐ |
| Azure Database for PostgreSQL can't store custom data types. | ☐ |

<details><summary>💡 Hint</summary>

Managed Instance was designed to be closer to a full SQL Server. PostgreSQL is known for extensible types.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Copilot in Azure can help generate T-SQL queries for Azure SQL Database. | Yes | Learn says so. |
| Cosmos DB storage is often managed by software developers as part of the app architecture. | Yes | Learn says this happens often. |
| Azure SQL Managed Instance gives less configuration flexibility than Azure SQL Database. | No | It gives more flexible configuration, with more admin responsibility. |
| Azure Database for PostgreSQL can't store custom data types. | No | PostgreSQL is a hybrid relational-object database that can store custom data types. |

Copilot for T-SQL; developers and Cosmos DB; MI is more flexible; PostgreSQL is relational-object.

📘 Source: [Identify data services](https://learn.microsoft.com/en-us/training/modules/explore-roles-responsibilities-world-of-data/3-data-services)

</details>

## 33. `lp1m2-033`

Match each requirement to the Azure data service.

Choices: **Azure SQL Database** · **Azure Database for MySQL** · **Azure Cosmos DB** · **Azure Storage**

- Fully managed SQL Server-based relational database
- Open-source database for a LAMP app
- Global NoSQL store with document and graph APIs
- Blob containers, file shares and key-value tables

<details><summary>✅ Answer</summary>

- Fully managed SQL Server-based relational database → **Azure SQL Database**. Azure SQL Database is managed PaaS on SQL Server.
- Open-source database for a LAMP app → **Azure Database for MySQL**. MySQL is common in LAMP stacks.
- Global NoSQL store with document and graph APIs → **Azure Cosmos DB**. Cosmos DB supports multiple APIs.
- Blob containers, file shares and key-value tables → **Azure Storage**. Those are Azure Storage options.

Relational (SQL, MySQL), NoSQL (Cosmos DB), files and tables (Storage).

📘 Source: [Identify data services](https://learn.microsoft.com/en-us/training/modules/explore-roles-responsibilities-world-of-data/3-data-services)

</details>

## 34. `lp1m2-034`

In a large company, analysts want to combine Azure SQL sales data with marketing data from other systems for enterprise reports. What does Learn say usually happens?

- **A.** Each report queries every source separately
- **B.** The OLTP database is moved to Cosmos DB
- **C.** Data is combined in an analytical data store
- **D.** Analysts copy every table into Excel

<details><summary>💡 Hint</summary>

Data from several systems has to come together somewhere before it's reported on.

</details>

<details><summary>✅ Answer</summary>

**C.** Data is combined in an analytical data store

- A: Querying each source separately doesn't combine the data.
- B: Moving the OLTP database doesn't combine sources.
- C: Correct. In large organizations, data is generally combined in an analytical store to support enterprise analytics.
- D: Copying into spreadsheets isn't Learn's approach.

Enterprise analytics: combine sources in an analytical store.

📘 Source: [Identify data services](https://learn.microsoft.com/en-us/training/modules/explore-roles-responsibilities-world-of-data/3-data-services)

</details>

## 35. `lp1m2-035`

A team chooses between PaaS and SaaS for a data tool. What does Learn say SaaS means?

- **A.** You manage the servers and patching
- **B.** It runs in your own datacenter
- **C.** You install it on your own laptop
- **D.** The whole product is a ready-to-use service

<details><summary>✅ Answer</summary>

**D.** The whole product is a ready-to-use service

- A: With SaaS you don't manage infrastructure.
- B: SaaS is delivered over the internet.
- C: SaaS needs no installation.
- D: Correct. SaaS delivers the entire product as a ready-to-use service over the internet.

SaaS = ready-to-use product; PaaS = managed platform for your data and apps.

📘 Source: [Identify data services](https://learn.microsoft.com/en-us/training/modules/explore-roles-responsibilities-world-of-data/3-data-services)

</details>

## 36. `lp1m2-036`

Which TWO data models can Azure Cosmos DB store, according to this unit? (Select two.)

- **A.** JSON documents
- **B.** Fixed-width text files
- **C.** Graphs
- **D.** Relational tables with foreign keys

<details><summary>💡 Hint</summary>

Cosmos DB is non-relational. Which options are NoSQL models?

</details>

<details><summary>✅ Answer</summary>

**A.** JSON documents  
**C.** Graphs

- A: Correct. Cosmos DB stores JSON documents.
- B: Fixed-width text is a file format.
- C: Correct. Cosmos DB supports graphs.
- D: Relational tables with foreign keys are Azure SQL territory.

Cosmos DB: documents, key-value, column-families, graphs.

📘 Source: [Identify data services](https://learn.microsoft.com/en-us/training/modules/explore-roles-responsibilities-world-of-data/3-data-services)

</details>

## 37. `lp1m2-037`

A media company needs scalable, cost-effective storage for millions of binary video files. Which Azure Storage option fits?

- **A.** Blob containers
- **B.** File shares
- **C.** Tables
- **D.** Azure SQL VM

<details><summary>✅ Answer</summary>

**A.** Blob containers

- A: Correct. Blob containers are scalable, cost-effective storage for binary files.
- B: File shares are network shares for corporate networks.
- C: Tables are key-value storage.
- D: A VM database isn't for storing video files.

Binary files at scale → blob containers.

📘 Source: [Identify data services](https://learn.microsoft.com/en-us/training/modules/explore-roles-responsibilities-world-of-data/3-data-services)

</details>

## 38. `lp1m2-038`

A data engineer must schedule nightly pipelines that copy data from transactional systems and transform it into an analytical store. Which Azure service fits?

- **A.** Microsoft Purview
- **B.** Azure Data Factory
- **C.** Azure Data Explorer
- **D.** Power BI

<details><summary>💡 Hint</summary>

Scheduling, copying and transforming data is pipeline work.

</details>

<details><summary>✅ Answer</summary>

**B.** Azure Data Factory

- A: Purview is for governance.
- B: Correct. Data Factory defines and schedules pipelines to transfer and transform data.
- C: Data Explorer queries logs and telemetry.
- D: Power BI is for reports.

Scheduled ETL pipelines → Azure Data Factory.

📘 Source: [Identify data services](https://learn.microsoft.com/en-us/training/modules/explore-roles-responsibilities-world-of-data/3-data-services)

</details>

## 39. `lp1m2-039`

Analysts want to build interactive reports and dashboards and share them across the company. Which service fits?

- **A.** Azure Data Factory
- **B.** Microsoft Power BI
- **C.** Azure Stream Analytics
- **D.** Microsoft Foundry

<details><summary>💡 Hint</summary>

Interactive reports and dashboards for business users.

</details>

<details><summary>✅ Answer</summary>

**B.** Microsoft Power BI

- A: Data Factory builds pipelines.
- B: Correct. Power BI is Microsoft's BI and visualization platform.
- C: Stream Analytics processes live streams.
- D: Foundry is for building AI solutions.

Reports and dashboards → Power BI.

📘 Source: [Identify data services](https://learn.microsoft.com/en-us/training/modules/explore-roles-responsibilities-world-of-data/3-data-services)

</details>

## 40. `lp1m2-040`

An operations team wants high-performance queries over application logs and IoT telemetry that include timestamps. Which service fits?

- **A.** Microsoft Purview
- **B.** Azure Database for MySQL
- **C.** Azure Data Explorer
- **D.** Azure Files

<details><summary>💡 Hint</summary>

Logs and telemetry with timestamps, queried at high speed.

</details>

<details><summary>✅ Answer</summary>

**C.** Azure Data Explorer

- A: Purview is governance.
- B: MySQL is a relational OLTP database.
- C: Correct. Data Explorer offers high-performance querying of log and telemetry data.
- D: Azure Files is file shares.

Timestamped logs and telemetry → Azure Data Explorer.

📘 Source: [Identify data services](https://learn.microsoft.com/en-us/training/modules/explore-roles-responsibilities-world-of-data/3-data-services)

</details>

## 41. `lp1m2-041`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Microsoft Fabric is a software as a service (SaaS) analytics platform. | ☐ |
| In Microsoft Fabric, you manage the servers and clusters yourself. | ☐ |
| Each Fabric workload keeps its own separate storage silo. | ☐ |

<details><summary>💡 Hint</summary>

SaaS means no servers to manage. Fabric workloads share one lake.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Microsoft Fabric is a software as a service (SaaS) analytics platform. | Yes | Learn says so. |
| In Microsoft Fabric, you manage the servers and clusters yourself. | No | Microsoft runs the infrastructure; you create workspaces and items. |
| Each Fabric workload keeps its own separate storage silo. | No | Fabric workloads share one storage layer, OneLake. |

Fabric = SaaS on OneLake, no servers to manage.

📘 Source: [Identify data services](https://learn.microsoft.com/en-us/training/modules/explore-roles-responsibilities-world-of-data/3-data-services)

</details>

## 42. `lp1m2-042`

A governance team wants a map of the company's data and to track data lineage across many systems. Which service fits?

- **A.** Power BI
- **B.** Azure Stream Analytics
- **C.** Microsoft Purview
- **D.** Azure Databricks

<details><summary>💡 Hint</summary>

A map of data and its lineage is about governance, not about analysis.

</details>

<details><summary>✅ Answer</summary>

**C.** Microsoft Purview

- A: Power BI visualizes data.
- B: Stream Analytics processes streams.
- C: Correct. Purview creates a data map and tracks lineage for governance and discoverability.
- D: Databricks processes data with Spark.

Data map + lineage → Purview.

📘 Source: [Identify data services](https://learn.microsoft.com/en-us/training/modules/explore-roles-responsibilities-world-of-data/3-data-services)

</details>

## 43. `lp1m2-043`

A team that already knows Apache Spark wants code-first notebooks for large-scale engineering on Delta Lake. Which service fits?

- **A.** Microsoft Purview
- **B.** Azure Databricks
- **C.** Azure Data Explorer
- **D.** Azure Table storage

<details><summary>💡 Hint</summary>

Spark skills, notebooks and Delta Lake. Which platform was built around them?

</details>

<details><summary>✅ Answer</summary>

**B.** Azure Databricks

- A: Purview is governance.
- B: Correct. Databricks is built on Apache Spark for code-first notebook workflows on Delta Lake.
- C: Data Explorer is for log and telemetry queries.
- D: Table storage is key-value.

Spark + notebooks + Delta Lake → Azure Databricks.

📘 Source: [Identify data services](https://learn.microsoft.com/en-us/training/modules/explore-roles-responsibilities-world-of-data/3-data-services)

</details>

## 44. `lp1m2-044`

A sensor stream must be read from an input, filtered with a query, and written to an output in real time. Which service does Learn describe for this?

- **A.** Azure Data Factory
- **B.** Azure SQL Managed Instance
- **C.** Microsoft Purview
- **D.** Azure Stream Analytics

<details><summary>✅ Answer</summary>

**D.** Azure Stream Analytics

- A: Data Factory schedules pipelines, typically batch.
- B: Managed Instance is a relational database.
- C: Purview is governance.
- D: Correct. Stream Analytics captures a stream from an input, applies a query and writes results to an output.

Input → query → output in real time → Stream Analytics.

📘 Source: [Identify data services](https://learn.microsoft.com/en-us/training/modules/explore-roles-responsibilities-world-of-data/3-data-services)

</details>

## 45. `lp1m2-045`

Match each need to the Azure or Microsoft data service.

Choices: **Azure Data Factory** · **Microsoft Fabric** · **Azure Stream Analytics** · **Microsoft Foundry**

- Schedule ETL pipelines across Azure services
- One SaaS workspace for engineering, warehousing and Power BI on OneLake
- Apply a query to a live event stream
- Build and deploy a multi-agent AI workflow

<details><summary>✅ Answer</summary>

- Schedule ETL pipelines across Azure services → **Azure Data Factory**. Data Factory defines and schedules pipelines.
- One SaaS workspace for engineering, warehousing and Power BI on OneLake → **Microsoft Fabric**. That's Fabric.
- Apply a query to a live event stream → **Azure Stream Analytics**. That's Stream Analytics.
- Build and deploy a multi-agent AI workflow → **Microsoft Foundry**. That's Foundry.

Pipelines, unified analytics, streaming, AI.

📘 Source: [Identify data services](https://learn.microsoft.com/en-us/training/modules/explore-roles-responsibilities-world-of-data/3-data-services)

</details>

## 46. `lp1m2-046`

A company already uses Microsoft Fabric and wants its pipelines to work directly with OneLake. What does Learn call the next generation of Azure Data Factory built into Fabric?

- **A.** Fabric Data Factory
- **B.** Real-Time Intelligence
- **C.** Fabric IQ
- **D.** Azure Data Explorer

<details><summary>💡 Hint</summary>

It's the same kind of service, now part of Fabric. The name reflects that.

</details>

<details><summary>✅ Answer</summary>

**A.** Fabric Data Factory

- A: Correct. Fabric Data Factory is the next generation of Data Factory, working with OneLake.
- B: Real-Time Intelligence handles streaming data in Fabric.
- C: Fabric IQ provides shared business definitions.
- D: Data Explorer is for logs and telemetry.

Data Factory inside Fabric → Fabric Data Factory.

📘 Source: [Identify data services](https://learn.microsoft.com/en-us/training/modules/explore-roles-responsibilities-world-of-data/3-data-services)

</details>

## 47. `lp1m2-047`

A team lists capabilities included in Microsoft Fabric. Which TWO are in Learn's list? (Select two.)

- **A.** Power BI visualization
- **B.** Physical server rack management
- **C.** On-premises tape backup jobs
- **D.** Real-Time Intelligence

<details><summary>💡 Hint</summary>

Fabric is cloud software for analytics. Rule out the physical hardware jobs.

</details>

<details><summary>✅ Answer</summary>

**A.** Power BI visualization  
**D.** Real-Time Intelligence

- A: Correct. Power BI is built into Fabric.
- B: Fabric is SaaS; you don't manage servers.
- C: Tape backup isn't a Fabric capability.
- D: Correct. Real-Time Intelligence is a Fabric capability.

Fabric: Data Factory, Lakehouse, Warehouse, data science, RTI, Power BI, databases, governance.

📘 Source: [Identify data services](https://learn.microsoft.com/en-us/training/modules/explore-roles-responsibilities-world-of-data/3-data-services)

</details>

## 48. `lp1m2-048`

In Fabric, Power BI reports connect to data through structured analytical layers that define measures, relationships and business logic. What are these called?

- **A.** Pipelines
- **B.** Event streams
- **C.** Blob containers
- **D.** Semantic models

<details><summary>💡 Hint</summary>

They sit between stored data and reports, and they give the data business meaning.

</details>

<details><summary>✅ Answer</summary>

**D.** Semantic models

- A: Pipelines move and transform data.
- B: Event streams carry real-time events.
- C: Blob containers store files.
- D: Correct. In Fabric, Power BI connects to data through semantic models.

Power BI in Fabric → semantic models.

📘 Source: [Identify data services](https://learn.microsoft.com/en-us/training/modules/explore-roles-responsibilities-world-of-data/3-data-services)

</details>

## 49. `lp1m2-049`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Power BI AI features can generate DAX measures. | ☐ |
| Azure Data Explorer is designed for querying data that includes a timestamp, such as logs. | ☐ |
| Microsoft Purview is used to schedule ETL pipelines. | ☐ |

<details><summary>💡 Hint</summary>

One service governs data and another runs pipelines. Don't mix them up.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Power BI AI features can generate DAX measures. | Yes | Learn lists generating DAX measures. |
| Azure Data Explorer is designed for querying data that includes a timestamp, such as logs. | Yes | Learn says so. |
| Microsoft Purview is used to schedule ETL pipelines. | No | Pipelines are Data Factory's job. Purview is governance and discoverability. |

Power BI AI; Data Explorer for timestamped data; Purview governs.

📘 Source: [Identify data services](https://learn.microsoft.com/en-us/training/modules/explore-roles-responsibilities-world-of-data/3-data-services)

</details>

## 50. `lp1m2-050`

Different teams define 'Customer' differently, and an AI agent gives inconsistent answers. Which Fabric capability is designed so people, tools and AI agents share the same definitions?

- **A.** Fabric IQ (preview)
- **B.** Azure Table storage
- **C.** Fabric Data Factory
- **D.** Azure Stream Analytics

<details><summary>✅ Answer</summary>

**A.** Fabric IQ (preview)

- A: Correct. Fabric IQ (preview) builds on OneLake and semantic models so everyone shares the same definitions.
- B: Table storage is key-value storage.
- C: Data Factory moves data.
- D: Stream Analytics processes streams.

Shared business definitions for people and AI → Fabric IQ.

📘 Source: [Identify data services](https://learn.microsoft.com/en-us/training/modules/explore-roles-responsibilities-world-of-data/3-data-services)

</details>

## 51. `lp1m2-051`

Match each team's request to the service.

Choices: **Azure Databricks** · **Azure Data Explorer** · **Microsoft Purview** · **Power BI**

- Notebook-based Spark jobs over Delta Lake
- Fast queries over billions of telemetry rows with timestamps
- Find trustworthy data and trace where a report's numbers came from
- Share an interactive sales dashboard

<details><summary>💡 Hint</summary>

Spark engineering, time-based log queries, governance or reports?

</details>

<details><summary>✅ Answer</summary>

- Notebook-based Spark jobs over Delta Lake → **Azure Databricks**. Databricks is code-first Spark.
- Fast queries over billions of telemetry rows with timestamps → **Azure Data Explorer**. Data Explorer queries logs and telemetry.
- Find trustworthy data and trace where a report's numbers came from → **Microsoft Purview**. Purview provides discoverability and lineage.
- Share an interactive sales dashboard → **Power BI**. Power BI builds and shares dashboards.

Pick by workload: Spark, telemetry, governance, BI.

📘 Source: [Identify data services](https://learn.microsoft.com/en-us/training/modules/explore-roles-responsibilities-world-of-data/3-data-services)

</details>

## 52. `lp1m2-052`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Microsoft Foundry is a platform as a service (PaaS) for enterprise AI. | ☐ |
| Fabric IQ and its ontology item are generally available, not in preview. | ☐ |
| Data engineers can use Purview to enforce data governance across the enterprise. | ☐ |
| Azure Databricks is built on the Microsoft SQL Server engine. | ☐ |

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Microsoft Foundry is a platform as a service (PaaS) for enterprise AI. | Yes | Learn describes it as a unified Azure PaaS. |
| Fabric IQ and its ontology item are generally available, not in preview. | No | Learn says they're in preview. |
| Data engineers can use Purview to enforce data governance across the enterprise. | Yes | Learn says so. |
| Azure Databricks is built on the Microsoft SQL Server engine. | No | Azure Databricks is built on Apache Spark. |

Foundry PaaS; IQ in preview; Purview governance; Databricks on Spark.

📘 Source: [Identify data services](https://learn.microsoft.com/en-us/training/modules/explore-roles-responsibilities-world-of-data/3-data-services)

</details>

## 53. `lp1m2-053`

A startup wants analytics with no infrastructure to manage at all: create a workspace, load data, build a warehouse and Power BI reports in the browser. Which choice best matches Learn?

- **A.** Azure SQL VM
- **B.** Microsoft Fabric
- **C.** Azure Databricks clusters they size and tune
- **D.** Azure Data Explorer alone

<details><summary>💡 Hint</summary>

"No infrastructure at all" and "in the browser" point to a SaaS product.

</details>

<details><summary>✅ Answer</summary>

**B.** Microsoft Fabric

- A: A VM means managing the server.
- B: Correct. Fabric is SaaS: you create workspaces and items, and Microsoft runs the infrastructure.
- C: Databricks is a managed service, but Learn positions it for code-first Spark work.
- D: Data Explorer alone covers logs and telemetry, not warehousing and reports.

No infrastructure, all-in-one → Fabric.

📘 Source: [Identify data services](https://learn.microsoft.com/en-us/training/modules/explore-roles-responsibilities-world-of-data/3-data-services)

</details>

## 54. `lp1m2-054`

Which TWO services does Learn say include AI features that help write code or queries in natural language? (Select two.)

- **A.** Azure Table storage
- **B.** Azure Databricks
- **C.** Azure Files
- **D.** Microsoft Fabric

<details><summary>💡 Hint</summary>

Look for analytics platforms with a built-in assistant, not storage services.

</details>

<details><summary>✅ Answer</summary>

**B.** Azure Databricks  
**D.** Microsoft Fabric

- A: Table storage has no such feature in Learn.
- B: Correct. Databricks has AI features to write Spark code and SQL.
- C: Azure Files has no such feature in Learn.
- D: Correct. Fabric includes Copilot features.

AI assistance: Fabric Copilot, Databricks AI features, Power BI AI, Copilot in Azure for SQL.

📘 Source: [Identify data services](https://learn.microsoft.com/en-us/training/modules/explore-roles-responsibilities-world-of-data/3-data-services)

</details>

## 55. `lp1m2-055`

Which service does Learn describe as a fully managed, standalone big data analytics platform?

- **A.** Azure Data Explorer
- **B.** Azure Files
- **C.** Azure Database for MySQL
- **D.** Azure Table storage

<details><summary>✅ Answer</summary>

**A.** Azure Data Explorer

- A: Correct. Data Explorer is a fully managed, standalone big data analytics platform.
- B: Azure Files is file shares.
- C: MySQL is an OLTP database.
- D: Table storage is key-value.

Standalone big data analytics for logs and telemetry → Data Explorer.

📘 Source: [Identify data services](https://learn.microsoft.com/en-us/training/modules/explore-roles-responsibilities-world-of-data/3-data-services)

</details>

---

Part of **DP-900 Prep**, a free course by Aryan Tripathi · [aryantripathi.dev/dp-900](https://aryantripathi.dev/dp-900) · Practice questions written from the public Microsoft Learn course DP-900T00. Not real exam questions. Not affiliated with Microsoft.
