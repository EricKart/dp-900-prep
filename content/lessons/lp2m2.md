# LP2 · M2: Explore relational database services in Azure

> **Learning path 2:** Explore relational data in Azure · **Skill area 2:** Identify considerations for relational data on Azure (20–25%) · about 35 min on Microsoft Learn  
> Study it interactively at [aryantripathi.dev/dp-900](https://aryantripathi.dev/dp-900/lp-2/explore-provision-deploy-relational-database-offerings-azure)

The same SQL Server engine comes in several Azure versions, and the exam loves asking which one fits. You'll learn the Azure SQL family and the managed services for open-source databases.

**In this lesson**

1. [Describe Azure SQL services and capabilities](#describe-azure-sql-services-and-capabilities)
2. [Describe Azure services for open-source databases](#describe-azure-services-for-open-source-databases)

## Describe Azure SQL services and capabilities

📘 Microsoft Learn: [Describe Azure SQL services and capabilities](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-relational-database-offerings-azure/2-azure-sql)

### Azure SQL family: SQL Server on VMs vs Managed Instance vs SQL Database

Three ways to get SQL Server in Azure. A **VM** is renting an **empty house** and bringing your own furniture (you maintain everything). **Managed Instance** is a **serviced apartment**: almost like home, but cleaning and repairs are done for you. **SQL Database** is a **hotel room** built for the cloud: least work, a few home comforts missing.

```mermaid
---
title: Which Azure SQL?
---
flowchart TD
    Q{"What does the<br/>app need?"}
    Q -->|"Full control of the OS<br/>and SQL Server"| V["SQL Server on<br/>Azure Virtual Machines<br/>IaaS"]
    Q -->|"Near-complete SQL Server<br/>features, managed"| M["Azure SQL<br/>Managed Instance<br/>PaaS"]
    Q -->|"A modern cloud app,<br/>least administration"| D["Azure SQL Database<br/>PaaS"]
    D --> S["Single database"]
    D --> E["Elastic pool<br/>databases share resources"]
```

**Key facts**

- **Azure SQL** is a family of SQL Server-based services in Azure.
- **SQL Server on Azure VMs**: **IaaS**. A VM with SQL Server installed. Great for **lift and shift** of existing on-premises SQL Server. **Fully compatible**; you manage **everything**: OS and SQL Server updates, configuration, backups. Its SLA covers the **VM**, not the SQL Server processes.
- VMs suit apps needing **operating system features** unsupported at PaaS level, **hybrid** deployments, dev/test without buying hardware, and **scaling up** by resizing the VM. You get **full administrative rights** over the DBMS and OS.
- **Azure SQL Managed Instance**: **PaaS** with **near-100% compatibility** with SQL Server (Enterprise Edition). Automated updates, backups and maintenance. Multiple databases per instance; **instance pools** share resources across smaller instances.
- Use Managed Instance for **most cloud migrations**, especially to **lift-and-shift an instance and all its databases** with **minimal changes**, without the overhead of a VM. Check readiness with an **Azure SQL assessment** (Azure Migrate or SQL Server enabled by Azure Arc).
- Managed Instance supports **SQL Server logins** and **Microsoft Entra ID** logins (single sign-on). All communications are **encrypted and signed** with certificates.
- **Azure SQL Database**: fully managed, highly scalable **PaaS** designed for the cloud; supports **most core database-level** capabilities. Best for **new cloud applications** or apps with **minimal instance-level dependencies**.
- Availability: VMs have an SLA for the VM; Managed Instance and SQL Database have an SLA that **increases with zone redundancy**.

|   | SQL Server on Azure VMs | Azure SQL Managed Instance | Azure SQL Database |
|---|---|---|---|
| Service type | IaaS | PaaS | PaaS |
| Compatibility | Full | Near-100% | Most core database-level features |
| Management | You manage OS, SQL updates, backups | Automated updates, backups, recovery | Automated updates, backups, recovery |
| Best for | Full control, OS access, lift and shift | Most migrations with minimal changes | New cloud apps |

> [!WARNING]
> **Exam traps**
>
> - VM = **IaaS**; Managed Instance and SQL Database = **PaaS**.
> - Highest compatibility without managing a VM → **Managed Instance**.
> - The VM SLA covers the **VM**, not SQL Server itself.

### Azure SQL Database: single, elastic pool, serverless, Hyperscale and security

Azure SQL Database is a **serviced flat in the cloud**. Rent **one flat** (single database), or **share a building's utilities** between several flats whose busy times differ (elastic pool). The **serverless** option dims the lights when nobody is home.

**Key facts**

- You create a **managed (logical) database server** and deploy databases on it. The server is an **administrative point** for databases, logins, firewall rules, auditing rules, threat detection policies and failover groups.
- **Single Database**: quick to set up; Microsoft manages the server. Resources are **preallocated** and charged per hour by default.
- **Serverless compute tier**: compute **scales automatically** within a range based on demand; you're billed for compute used, and in General Purpose the database can **pause when inactive**.
- **Elastic Pool**: multiple databases **share resources** (memory, storage, processing). Good when databases' demand **varies over time**, such as payroll at month-end and reporting mid-month, to **reduce costs**.
- **Hyperscale**: very large databases, **up to 128 TB**, with rapid scaling and fast backup and restore.
- Use cases: **modern cloud apps** with the latest SQL Server features, **high availability**, and **variable load**. It's **low-cost** with minimal administration, but not fully compatible with on-premises SQL Server.
- Benefits: automatic **updates and patching**; scalability; SLA that increases with **zone redundancy**; **point-in-time restore**; replication to other regions.
- **Microsoft Defender for SQL**: vulnerability assessment and **Advanced Threat Protection** (detects SQL injection and anomalous access). **Auditing** writes events to a log, such as a storage account. Encryption **at rest and in motion**.
- **Free tier**: monthly limits of **100,000 vCore seconds** of serverless compute and **32 GB** storage per database. **Copilot in Azure** answers natural language questions about your database.

| Option | Best for |
|---|---|
| Single database | One database, quick setup, preallocated resources |
| Serverless tier | Variable or intermittent use; auto-scale and auto-pause |
| Elastic pool | Many databases whose peaks happen at different times |
| Hyperscale | Very large databases up to 128 TB |

> [!WARNING]
> **Exam traps**
>
> - Elastic pool = **shared resources** across databases with different peak times.
> - Serverless can **pause** when inactive (General Purpose).
> - Point-in-time restore recovers a database to **any point in the past** (within retention).

## Describe Azure services for open-source databases

📘 Microsoft Learn: [Describe Azure services for open-source databases](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-relational-database-offerings-azure/3-azure-database-open-source)

Already run **MySQL or PostgreSQL**? Azure offers them as **managed services**, so you move your app over **without big changes** and stop worrying about patches, backups and hardware.

```mermaid
---
title: Keep your open-source engine
---
flowchart TD
    Q{"Which engine does<br/>the app use today?"}
    Q -->|"MySQL<br/>LAMP and PHP apps"| M["Azure Database<br/>for MySQL"]
    Q -->|"PostgreSQL: custom<br/>types, spatial data"| P["Azure Database<br/>for PostgreSQL"]
    M --> B["Azure adds<br/>backups, patching,<br/>high availability"]
    P --> B
```

**Key facts**

- Azure offers managed services for **MySQL** and **PostgreSQL** so organizations can move on-premises apps to Azure **quickly, without significant changes**.
- **MySQL**: simple-to-use open-source DBMS, popular for **LAMP** apps. Editions: **Community** (free), Standard and Enterprise (commercial).
- **PostgreSQL**: an **object-relational** database: relational tables plus **custom data types**; **extensible** with code modules; stores **geometric data** (lines, circles, polygons). Its procedural language is **PL/pgSQL**.
- **Azure Database for MySQL**: PaaS based on **MySQL Community Edition**. High availability with automatic failover; pay for what you use; **automatic backups with point-in-time restore up to 35 days (7 by default)**; firewall rules and optional **TLS**; monitoring with alerts, metrics and logs.
- Some MySQL operations aren't available, mainly **security and administration** functions, because Azure manages the server.
- **Flexible Server** (MySQL and PostgreSQL): fully managed, more **granular control** and cost optimization; **free for 12 months** with an Azure free account.
- **Azure Database for PostgreSQL**: same availability, performance, scaling, security and admin benefits as MySQL. Some on-premises **extensions** aren't available; Azure supports a set of extensions.
- You can keep using **pgAdmin**, but server-focused functions like server backup and restore aren't available. **Query store** records query information in the **azure_sys** database (query_store.qs_view) for tuning.

|   | Azure Database for MySQL | Azure Database for PostgreSQL |
|---|---|---|
| Based on | MySQL Community Edition | PostgreSQL |
| Known for | LAMP web apps, simplicity | Object-relational, custom types, geometric data |
| Backups | Automatic, point-in-time restore up to 35 days (7 default) | Same benefits as MySQL |
| Flexible Server | Granular control; free 12 months with free account | Granular control; free 12 months with free account |

> [!WARNING]
> **Exam traps**
>
> - Azure Database for MySQL is based on the **Community** edition.
> - PITR: up to **35 days**, **7 days** by default.
> - PostgreSQL query store saves data in **azure_sys**.

## Check yourself

- **Practice questions:** [lp2m2 on GitHub](../../practice/lp2m2.md), or [on the site](https://aryantripathi.dev/dp-900/lp-2/explore-provision-deploy-relational-database-offerings-azure/practice) with hints and saved progress
- **Cheat sheet:** [Learning path 2](../cheatsheets/lp2.md)
- **Microsoft Learn exercise:** [Explore Azure relational database services](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-relational-database-offerings-azure/4-exercise-provision-relational-azure-data-services)
- **Hands-on lab:** [lp2-attendance-sql](../../labs/lp2-attendance-sql/README.md)

---

Part of **DP-900 Prep**, a free course by Aryan Tripathi · [aryantripathi.dev/dp-900](https://aryantripathi.dev/dp-900) · Written from the public Microsoft Learn course DP-900T00. Not affiliated with Microsoft.
