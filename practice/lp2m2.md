# Practice: LP2 · M2 Explore relational database services in Azure

> 50 questions · try each one before opening the hint, then the answer · [lesson](../content/lessons/lp2m2.md) · [interactive version](https://aryantripathi.dev/dp-900/lp-2/explore-provision-deploy-relational-database-offerings-azure)

## 1. `lp2m2-001`

A company wants SQL Server in Azure with full control of the operating system and SQL Server configuration. Which option is IaaS?

- **A.** Azure SQL elastic pool
- **B.** Azure SQL Database
- **C.** SQL Server on Azure VMs
- **D.** Azure SQL Managed Instance

<details><summary>💡 Hint</summary>

Full control of the operating system means you need a server of your own.

</details>

<details><summary>✅ Answer</summary>

**C.** SQL Server on Azure VMs

- A: Elastic pools are part of SQL Database (PaaS).
- B: SQL Database is PaaS.
- C: Correct. A VM running SQL Server is IaaS with full control.
- D: Managed Instance is PaaS.

Full control, IaaS → SQL Server on Azure VMs.

📘 Source: [Describe Azure SQL services and capabilities](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-relational-database-offerings-azure/2-azure-sql)

</details>

## 2. `lp2m2-002`

A startup is building a brand-new cloud application and wants a fully managed, highly scalable relational database. Which option does Learn suggest?

- **A.** SQL Server on Azure VMs
- **B.** Azure SQL Managed Instance
- **C.** Azure Table storage
- **D.** Azure SQL Database

<details><summary>💡 Hint</summary>

New app, fully managed, relational. There's no old instance to stay compatible with.

</details>

<details><summary>✅ Answer</summary>

**D.** Azure SQL Database

- A: A VM means managing the OS and SQL Server yourself.
- B: Managed Instance is aimed at migrations needing instance-level compatibility.
- C: Table storage is NoSQL key-value.
- D: Correct. SQL Database is designed for the cloud and suits new cloud solutions.

New cloud app → Azure SQL Database.

📘 Source: [Describe Azure SQL services and capabilities](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-relational-database-offerings-azure/2-azure-sql)

</details>

## 3. `lp2m2-003`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Azure SQL Managed Instance is a platform as a service (PaaS) option. | ☐ |
| With SQL Server on Azure VMs, Microsoft patches SQL Server for you. | ☐ |
| Azure SQL Database is an IaaS virtual machine you manage. | ☐ |

<details><summary>💡 Hint</summary>

Two of the Azure SQL options are PaaS. Which one leaves patching to you?

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Azure SQL Managed Instance is a platform as a service (PaaS) option. | Yes | Learn says so. |
| With SQL Server on Azure VMs, Microsoft patches SQL Server for you. | No | On a VM you manage OS and SQL Server updates yourself. |
| Azure SQL Database is an IaaS virtual machine you manage. | No | Azure SQL Database is a fully managed PaaS service. |

MI and SQL DB are PaaS; VMs are IaaS and self-managed.

📘 Source: [Describe Azure SQL services and capabilities](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-relational-database-offerings-azure/2-azure-sql)

</details>

## 4. `lp2m2-004`

A company wants to move a whole on-premises SQL Server instance and all its databases to Azure with minimal changes, without managing a VM. Which option fits?

- **A.** Azure SQL Managed Instance
- **B.** Azure Database for MySQL
- **C.** Azure SQL Database single database
- **D.** SQL Server on Azure VMs

<details><summary>✅ Answer</summary>

**A.** Azure SQL Managed Instance

- A: Correct. Managed Instance suits lifting and shifting an instance with minimal changes, without VM overhead.
- B: MySQL is a different database engine.
- C: SQL Database may lack some instance-level features the app depends on.
- D: A VM works, but means managing the server yourself.

Instance migration, minimal changes, no VM → Managed Instance.

📘 Source: [Describe Azure SQL services and capabilities](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-relational-database-offerings-azure/2-azure-sql)

</details>

## 5. `lp2m2-005`

Which Azure SQL option offers near-100% compatibility with on-premises SQL Server while Microsoft handles updates and backups?

- **A.** Azure SQL Managed Instance
- **B.** SQL Server on Azure VMs
- **C.** Azure SQL Database single database
- **D.** Azure Cosmos DB for NoSQL

<details><summary>✅ Answer</summary>

**A.** Azure SQL Managed Instance

- A: Correct. Managed Instance provides near-100% compatibility and automated maintenance.
- B: VMs are fully compatible, but you manage updates and backups.
- C: SQL Database supports most core database-level features, not near-100%.
- D: Cosmos DB is NoSQL.

Near-100% compatible + managed → Managed Instance.

📘 Source: [Describe Azure SQL services and capabilities](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-relational-database-offerings-azure/2-azure-sql)

</details>

## 6. `lp2m2-006`

An app needs operating system features that aren't supported at the PaaS level. Which option does Learn suggest?

- **A.** Azure SQL serverless tier
- **B.** Azure SQL Database
- **C.** SQL Server on Azure VMs
- **D.** Azure SQL Managed Instance

<details><summary>💡 Hint</summary>

The app needs something PaaS doesn't expose. Which option gives you the whole machine?

</details>

<details><summary>✅ Answer</summary>

**C.** SQL Server on Azure VMs

- A: Serverless is a SQL Database compute tier.
- B: SQL Database is PaaS, without OS access.
- C: Correct. VMs suit applications requiring OS features unsupported at PaaS level.
- D: Managed Instance is PaaS, without OS access.

Need OS-level access → VM.

📘 Source: [Describe Azure SQL services and capabilities](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-relational-database-offerings-azure/2-azure-sql)

</details>

## 7. `lp2m2-007`

Match each Azure SQL option to its service type and compatibility.

Choices: **IaaS, fully compatible** · **PaaS, near-100% compatible** · **PaaS, most core features**

- SQL Server on Azure VMs
- Azure SQL Managed Instance
- Azure SQL Database

<details><summary>✅ Answer</summary>

- SQL Server on Azure VMs → **IaaS, fully compatible**. VMs are IaaS and fully compatible.
- Azure SQL Managed Instance → **PaaS, near-100% compatible**. MI is PaaS with near-100% compatibility.
- Azure SQL Database → **PaaS, most core features**. SQL Database is PaaS supporting most core database-level capabilities.

VM → MI → SQL DB: less compatibility work, more automation.

📘 Source: [Describe Azure SQL services and capabilities](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-relational-database-offerings-azure/2-azure-sql)

</details>

## 8. `lp2m2-008`

Before migrating, a DBA wants to know whether on-premises SQL Server instances are ready for Azure SQL. What does Learn suggest?

- **A.** Create an elastic pool first
- **B.** Enable zone redundancy
- **C.** Copy the databases and hope
- **D.** Run an Azure SQL assessment

<details><summary>💡 Hint</summary>

Find out what would break before you move anything.

</details>

<details><summary>✅ Answer</summary>

**D.** Run an Azure SQL assessment

- A: An elastic pool doesn't check compatibility.
- B: Zone redundancy affects availability, not compatibility.
- C: Learn suggests assessing first.
- D: Correct. An Azure SQL assessment (with Azure Migrate or SQL Server enabled by Azure Arc) reports migration readiness.

Check readiness → Azure SQL assessment.

📘 Source: [Describe Azure SQL services and capabilities](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-relational-database-offerings-azure/2-azure-sql)

</details>

## 9. `lp2m2-009`

A team runs SQL Server on an Azure VM and asks what the availability SLA covers. What does Learn say?

- **A.** The SQL Server processes and every database
- **B.** Nothing; VMs have no SLA
- **C.** The client applications that connect
- **D.** The VM itself, not the SQL Server processes on it

<details><summary>💡 Hint</summary>

With IaaS, where does Microsoft's responsibility stop?

</details>

<details><summary>✅ Answer</summary>

**D.** The VM itself, not the SQL Server processes on it

- A: Learn says the SLA doesn't cover SQL Server processes.
- B: VMs do have an enterprise-class SLA.
- C: Client applications aren't covered.
- D: Correct. The SLA covers the VMs, not the SQL Server processes running on them.

VM SLA = the VM.

📘 Source: [Describe Azure SQL services and capabilities](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-relational-database-offerings-azure/2-azure-sql)

</details>

## 10. `lp2m2-010`

A company is considering SQL Server on Azure VMs. Which TWO uses does Learn describe? (Select two.)

- **A.** Avoiding all database administration work
- **B.** Getting automated OS patching from Microsoft
- **C.** Extending on-premises apps in a hybrid setup
- **D.** Rapid dev and test without new hardware

<details><summary>✅ Answer</summary>

**C.** Extending on-premises apps in a hybrid setup  
**D.** Rapid dev and test without new hardware

- A: Learn says VMs don't eliminate the need to administer your DBMS.
- B: On a VM you manage OS updates yourself.
- C: Correct. VMs can extend on-premises apps in hybrid deployments.
- D: Correct. VMs enable rapid dev/test without buying nonproduction hardware.

VMs: dev/test, lift and shift, hybrid, scale up by resizing.

📘 Source: [Describe Azure SQL services and capabilities](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-relational-database-offerings-azure/2-azure-sql)

</details>

## 11. `lp2m2-011`

Users of a Managed Instance want single sign-on instead of typing a username and password each time. Which login type does Learn mention?

- **A.** SQL Server database engine logins
- **B.** Storage account shared access keys
- **C.** Microsoft Entra ID logins
- **D.** Anonymous public logins

<details><summary>💡 Hint</summary>

Single sign-on needs an identity service rather than a login stored in the database.

</details>

<details><summary>✅ Answer</summary>

**C.** Microsoft Entra ID logins

- A: SQL Server logins need a username and password each time.
- B: Shared keys are a storage concept, not MI logins.
- C: Correct. Entra authentication allows single sign-on.
- D: Learn doesn't describe anonymous logins.

Single sign-on → Microsoft Entra authentication.

📘 Source: [Describe Azure SQL services and capabilities](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-relational-database-offerings-azure/2-azure-sql)

</details>

## 12. `lp2m2-012`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| You can quickly resize an Azure VM running SQL Server without reinstalling the software. | ☐ |
| Azure SQL Managed Instance can host multiple databases on the same instance. | ☐ |
| Azure SQL Database is fully compatible with every on-premises SQL Server feature. | ☐ |
| Managed Instance sends its communications unencrypted inside Azure. | ☐ |

<details><summary>💡 Hint</summary>

Of the PaaS options, one is nearly fully compatible, and it isn't the single database.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| You can quickly resize an Azure VM running SQL Server without reinstalling the software. | Yes | Learn says so. |
| Azure SQL Managed Instance can host multiple databases on the same instance. | Yes | Learn says so. |
| Azure SQL Database is fully compatible with every on-premises SQL Server feature. | No | Some features an on-premises app depends on might not be available. |
| Managed Instance sends its communications unencrypted inside Azure. | No | Learn: all communications are encrypted and signed using certificates. |

Resize VMs; MI hosts many databases; SQL DB isn't fully compatible; MI encrypts traffic.

📘 Source: [Describe Azure SQL services and capabilities](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-relational-database-offerings-azure/2-azure-sql)

</details>

## 13. `lp2m2-013`

An old app uses advanced SQL Server instance features. The team wants to move it with minimal changes and less admin work than a VM. Which is the better choice, and why?

- **A.** Managed Instance, for its higher compatibility level
- **B.** Cosmos DB, because it's globally distributed
- **C.** SQL Database, because it's fully compatible
- **D.** A VM, because Microsoft manages the VM for you

<details><summary>💡 Hint</summary>

They want few changes and little admin. Which PaaS option is closest to a full SQL Server instance?

</details>

<details><summary>✅ Answer</summary>

**A.** Managed Instance, for its higher compatibility level

- A: Correct. MI has higher compatibility than SQL Database and less admin overhead than a VM.
- B: Cosmos DB is NoSQL and would need a rewrite.
- C: SQL Database isn't fully compatible with on-premises SQL Server.
- D: On a VM, you manage the server.

Advanced features + minimal changes + less admin → Managed Instance.

📘 Source: [Describe Azure SQL services and capabilities](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-relational-database-offerings-azure/2-azure-sql)

</details>

## 14. `lp2m2-014`

Match each scenario to the Azure SQL option.

Choices: **SQL Server on Azure VMs** · **Azure SQL Managed Instance** · **Azure SQL Database**

- Lift and shift with no changes, keeping full control of server configuration
- Migrate many databases from one instance with minimal code changes
- A new cloud-native app with minimal instance-level dependencies
- The organization already has IT staff to maintain virtual machines

<details><summary>✅ Answer</summary>

- Lift and shift with no changes, keeping full control of server configuration → **SQL Server on Azure VMs**. VMs are fully compatible with full control.
- Migrate many databases from one instance with minimal code changes → **Azure SQL Managed Instance**. MI is for most migrations with minimal changes.
- A new cloud-native app with minimal instance-level dependencies → **Azure SQL Database**. SQL Database suits new cloud solutions.
- The organization already has IT staff to maintain virtual machines → **SQL Server on Azure VMs**. Learn: a VM is a good choice when IT resources are available to maintain it.

Control → VM; migration → MI; new cloud app → SQL Database.

📘 Source: [Describe Azure SQL services and capabilities](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-relational-database-offerings-azure/2-azure-sql)

</details>

## 15. `lp2m2-015`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| SQL Server on Azure VMs removes the need to administer the DBMS carefully. | ☐ |
| Instance pools let smaller managed instances share resources efficiently. | ☐ |
| The availability SLA for Managed Instance increases with zone redundancy. | ☐ |
| Managed Instance gives you full administrative rights over the operating system. | ☐ |

<details><summary>💡 Hint</summary>

PaaS never gives you the operating system. On a VM, the database is still yours to run.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| SQL Server on Azure VMs removes the need to administer the DBMS carefully. | No | Learn: using VMs doesn't eliminate the need to administer your DBMS. |
| Instance pools let smaller managed instances share resources efficiently. | Yes | Learn mentions instance pools. |
| The availability SLA for Managed Instance increases with zone redundancy. | Yes | Learn says so. |
| Managed Instance gives you full administrative rights over the operating system. | No | That's VMs. MI abstracts the hardware and OS. |

VMs still need careful admin; instance pools; zone redundancy; OS access only on VMs.

📘 Source: [Describe Azure SQL services and capabilities](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-relational-database-offerings-azure/2-azure-sql)

</details>

## 16. `lp2m2-016`

A bank's DBA says, “We picked Managed Instance, so we no longer control security or resource allocation.” What's the correction?

- **A.** Managed Instance has no security features at all
- **B.** That's right; Microsoft controls all security
- **C.** Maintenance is automated; security stays yours
- **D.** You control the operating system and nothing else

<details><summary>✅ Answer</summary>

**C.** Maintenance is automated; security stays yours

- A: MI includes security, such as encrypted communications.
- B: Learn says you control security and resource allocation.
- C: Correct. MI automates backups and patching, but you control security and resource allocation for your databases.
- D: MI abstracts the OS; you don't control it.

MI: Microsoft automates maintenance; you keep security and resources.

📘 Source: [Describe Azure SQL services and capabilities](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-relational-database-offerings-azure/2-azure-sql)

</details>

## 17. `lp2m2-017`

Which TWO tasks does Azure SQL Managed Instance automate, according to Learn? (Select two.)

- **A.** Backups and database replication
- **B.** Software installation and patching
- **C.** Writing the application's queries
- **D.** Designing the database schema

<details><summary>💡 Hint</summary>

A managed service takes over maintenance. Your data design stays with you.

</details>

<details><summary>✅ Answer</summary>

**A.** Backups and database replication  
**B.** Software installation and patching

- A: Correct. Backups and replication (including system databases) are automated.
- B: Correct. OS and DBMS installation and patching are automated.
- C: Your queries are still yours to write.
- D: Schema design is still your job.

MI automates patching, resizing, backups, replication, HA and monitoring setup.

📘 Source: [Describe Azure SQL services and capabilities](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-relational-database-offerings-azure/2-azure-sql)

</details>

## 18. `lp2m2-018`

A VM running SQL Server needs more memory and CPU for a heavy month. What does Learn say you can do?

- **A.** Rebuild the VM from scratch with more RAM
- **B.** Add the VM to an Azure SQL elastic pool
- **C.** Move the VM to a different Azure region
- **D.** Resize the VM, without reinstalling

<details><summary>💡 Hint</summary>

A cloud VM's hardware isn't fixed. Do you need to start again to change it?

</details>

<details><summary>✅ Answer</summary>

**D.** Resize the VM, without reinstalling

- A: A rebuild isn't needed.
- B: Elastic pools belong to Azure SQL Database.
- C: Changing region doesn't add memory or CPU.
- D: Correct. You can quickly resize an Azure VM without reinstalling the software on it.

Scale up a SQL VM by resizing it.

📘 Source: [Describe Azure SQL services and capabilities](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-relational-database-offerings-azure/2-azure-sql)

</details>

## 19. `lp2m2-019`

A payroll database is busy at month-end and a reporting database is busy mid-month. The company wants them to share resources to cut costs. Which option fits?

- **A.** SQL Server on a VM
- **B.** Elastic pool
- **C.** Hyperscale
- **D.** Single database

<details><summary>💡 Hint</summary>

The busy periods don't overlap, so one set of resources could serve both databases.

</details>

<details><summary>✅ Answer</summary>

**B.** Elastic pool

- A: A VM doesn't pool PaaS database resources.
- B: Correct. Elastic pools let databases share resources when demand varies over time; this is Learn's own example.
- C: Hyperscale is for very large databases.
- D: A single database has its own preallocated resources.

Different peak times, shared resources → elastic pool.

📘 Source: [Describe Azure SQL services and capabilities](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-relational-database-offerings-azure/2-azure-sql)

</details>

## 20. `lp2m2-020`

A company's database will grow to around 100 TB and needs fast backup and restore. Which Azure SQL Database tier fits?

- **A.** Elastic pool
- **B.** Free tier
- **C.** Serverless
- **D.** Hyperscale

<details><summary>💡 Hint</summary>

Around 100 TB needs the tier designed for very large databases.

</details>

<details><summary>✅ Answer</summary>

**D.** Hyperscale

- A: Elastic pools share resources between databases.
- B: The free tier includes 32 GB of storage per database.
- C: Serverless is about auto-scaling compute and pausing.
- D: Correct. Hyperscale supports very large databases, up to 128 TB, with fast backup and restore.

Very large databases → Hyperscale.

📘 Source: [Describe Azure SQL services and capabilities](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-relational-database-offerings-azure/2-azure-sql)

</details>

## 21. `lp2m2-021`

Someone deletes important rows by mistake at 10:15. The team wants the database as it was at 10:00. Which feature does Learn describe?

- **A.** Advanced Threat Protection
- **B.** Elastic pool
- **C.** Auditing
- **D.** Point-in-time restore (PITR)

<details><summary>💡 Hint</summary>

They want to go back to an exact moment before the mistake.

</details>

<details><summary>✅ Answer</summary>

**D.** Point-in-time restore (PITR)

- A: Threat Protection detects suspicious activity.
- B: Elastic pools share resources.
- C: Auditing records events; it doesn't restore data.
- D: Correct. Point-in-time restore recovers a database to its state at a past point in time.

Recover to a past moment → point-in-time restore.

📘 Source: [Describe Azure SQL services and capabilities](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-relational-database-offerings-azure/2-azure-sql)

</details>

## 22. `lp2m2-022`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Azure SQL Database automatically updates and patches the SQL Server software. | ☐ |
| Azure SQL Database encrypts data at rest and in motion. | ☐ |
| Azure SQL Database is fully compatible with every on-premises SQL Server installation. | ☐ |

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Azure SQL Database automatically updates and patches the SQL Server software. | Yes | Learn says so. |
| Azure SQL Database encrypts data at rest and in motion. | Yes | Learn says so. |
| Azure SQL Database is fully compatible with every on-premises SQL Server installation. | No | It isn't fully compatible with on-premises installations. |

Auto-patched, encrypted, not fully compatible.

📘 Source: [Describe Azure SQL services and capabilities](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-relational-database-offerings-azure/2-azure-sql)

</details>

## 23. `lp2m2-023`

A developer wants to start building on Azure SQL Database at no cost. What does Learn say is available?

- **A.** A free tier with monthly limits
- **B.** No free option of any kind for SQL Database
- **C.** Unlimited free Hyperscale databases
- **D.** A free VM running SQL Server Enterprise

<details><summary>💡 Hint</summary>

There's a way to start without paying, but with a cap.

</details>

<details><summary>✅ Answer</summary>

**A.** A free tier with monthly limits

- A: Correct. The free tier gives 100,000 vCore seconds of serverless compute and 32 GB storage per database each month.
- B: Learn describes a free tier.
- C: Hyperscale isn't free and unlimited.
- D: Learn doesn't describe a free Enterprise VM.

Free tier: 100,000 vCore seconds + 32 GB per database per month.

📘 Source: [Describe Azure SQL services and capabilities](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-relational-database-offerings-azure/2-azure-sql)

</details>

## 24. `lp2m2-024`

A security team wants alerts about possible SQL injection attacks against an Azure SQL database. Which capability provides this?

- **A.** An elastic pool for the database
- **B.** Point-in-time restore
- **C.** Advanced Threat Protection
- **D.** The Hyperscale service tier

<details><summary>💡 Hint</summary>

You need something that watches for suspicious activity and alerts you.

</details>

<details><summary>✅ Answer</summary>

**C.** Advanced Threat Protection

- A: Elastic pools share resources.
- B: Point-in-time restore recovers data.
- C: Correct. Advanced Threat Protection (part of Defender for SQL) alerts on SQL injection and anomalous access.
- D: Hyperscale is for large databases.

SQL injection alerts → Advanced Threat Protection.

📘 Source: [Describe Azure SQL services and capabilities](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-relational-database-offerings-azure/2-azure-sql)

</details>

## 25. `lp2m2-025`

A dev database is used for a few hours a week. The team wants compute to scale with demand and pause when idle, paying only for compute used. Which option fits?

- **A.** A preallocated single database
- **B.** SQL Server on an Azure VM
- **C.** The serverless compute tier
- **D.** The Hyperscale service tier

<details><summary>✅ Answer</summary>

**C.** The serverless compute tier

- A: Preallocated resources are charged per hour whether used or not.
- B: A VM runs (and costs) until you stop it.
- C: Correct. Serverless scales compute within a range, bills for compute used and can pause when inactive (General Purpose).
- D: Hyperscale targets very large databases.

Intermittent use → serverless.

📘 Source: [Describe Azure SQL services and capabilities](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-relational-database-offerings-azure/2-azure-sql)

</details>

## 26. `lp2m2-026`

An admin needs one place to manage firewall rules, logins, auditing rules and failover groups for several Azure SQL databases. What does Learn call it?

- **A.** The logical SQL Database server for them
- **B.** The elastic pool for those databases
- **C.** The managed instance pool
- **D.** The Hyperscale service tier

<details><summary>💡 Hint</summary>

It's an administrative container for several databases, not a resource pool or a tier.

</details>

<details><summary>✅ Answer</summary>

**A.** The logical SQL Database server for them

- A: Correct. A SQL Database server is a logical construct and central administrative point for these settings.
- B: An elastic pool shares compute and storage.
- C: Instance pools belong to Managed Instance.
- D: Hyperscale is a service tier.

Central admin point → logical server.

📘 Source: [Describe Azure SQL services and capabilities](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-relational-database-offerings-azure/2-azure-sql)

</details>

## 27. `lp2m2-027`

Match each requirement to the Azure SQL Database feature.

Choices: **Elastic pool** · **Serverless tier** · **Hyperscale** · **Auditing**

- Several databases share resources as their peaks differ
- Compute scales automatically and can pause when idle
- A 120 TB database with fast restores
- Write database events to a log in a storage account

<details><summary>💡 Hint</summary>

Sharing, pausing when idle, very large size, or a record of events?

</details>

<details><summary>✅ Answer</summary>

- Several databases share resources as their peaks differ → **Elastic pool**. Elastic pools share resources.
- Compute scales automatically and can pause when idle → **Serverless tier**. That's serverless.
- A 120 TB database with fast restores → **Hyperscale**. Hyperscale supports up to 128 TB.
- Write database events to a log in a storage account → **Auditing**. Auditing writes an audit log.

Pools share, serverless scales and pauses, Hyperscale grows big, auditing records.

📘 Source: [Describe Azure SQL services and capabilities](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-relational-database-offerings-azure/2-azure-sql)

</details>

## 28. `lp2m2-028`

Which TWO workloads does Learn list as common uses of Azure SQL Database? (Select two.)

- **A.** Workloads that require full on-premises compatibility
- **B.** Applications that require high availability
- **C.** Apps that need direct access to the operating system
- **D.** Systems with variable load that need to scale up and down quickly

<details><summary>✅ Answer</summary>

**B.** Applications that require high availability  
**D.** Systems with variable load that need to scale up and down quickly

- A: SQL Database isn't fully compatible with on-premises SQL Server.
- B: Correct. High availability is a listed use.
- C: OS access needs a VM.
- D: Correct. Variable load with quick scaling is a listed use.

Modern cloud apps, high availability, variable load.

📘 Source: [Describe Azure SQL services and capabilities](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-relational-database-offerings-azure/2-azure-sql)

</details>

## 29. `lp2m2-029`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| By default, single databases have preallocated resources charged per hour. | ☐ |
| Auditing in Azure SQL Database has no role in compliance. | ☐ |
| Elastic pools can be shared by databases from any customer. | ☐ |

<details><summary>💡 Hint</summary>

Auditing is used to prove what happened. A pool belongs to one customer.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| By default, single databases have preallocated resources charged per hour. | Yes | Learn says so. |
| Auditing in Azure SQL Database has no role in compliance. | No | Auditing helps you maintain regulatory compliance. |
| Elastic pools can be shared by databases from any customer. | No | Only your databases can use the pool. |

Preallocated by default; auditing for compliance; pools are yours.

📘 Source: [Describe Azure SQL services and capabilities](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-relational-database-offerings-azure/2-azure-sql)

</details>

## 30. `lp2m2-030`

A business expects its database's load to rise sharply during a campaign and wants to add resources without a costly manual upgrade. Which Azure SQL Database benefit fits?

- **A.** Its lack of updates
- **B.** Its on-premises compatibility
- **C.** Its fixed hardware sizing
- **D.** Its scalability features

<details><summary>💡 Hint</summary>

The load will rise sharply. Which quality lets you add resources easily?

</details>

<details><summary>✅ Answer</summary>

**D.** Its scalability features

- A: It's automatically updated.
- B: It isn't fully on-premises compatible.
- C: Learn doesn't describe fixed sizing as a benefit.
- D: Correct. Scalability lets you increase resources without a costly manual upgrade.

Grow without manual upgrades → scalability.

📘 Source: [Describe Azure SQL services and capabilities](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-relational-database-offerings-azure/2-azure-sql)

</details>

## 31. `lp2m2-031`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Advanced Threat Protection detects anomalous activity and recommends how to mitigate it. | ☐ |
| Microsoft Defender for SQL includes vulnerability assessment. | ☐ |
| Azure SQL Database databases can't be replicated to other regions. | ☐ |
| Copilot in Azure with Azure SQL Database replaces the need for any security features. | ☐ |

<details><summary>💡 Hint</summary>

AI assistance doesn't replace security. Managed databases can be copied to other regions.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Advanced Threat Protection detects anomalous activity and recommends how to mitigate it. | Yes | Learn says alerts include details and recommended actions. |
| Microsoft Defender for SQL includes vulnerability assessment. | Yes | Learn says so. |
| Azure SQL Database databases can't be replicated to other regions. | No | Learn: databases can be replicated to different regions for resiliency and disaster recovery. |
| Copilot in Azure with Azure SQL Database replaces the need for any security features. | No | Copilot answers questions; it doesn't replace security features. |

Defender for SQL, replication and Copilot each have a separate role.

📘 Source: [Describe Azure SQL services and capabilities](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-relational-database-offerings-azure/2-azure-sql)

</details>

## 32. `lp2m2-032`

Match each business problem to the Azure SQL Database capability.

Choices: **Point-in-time restore** · **Advanced Threat Protection** · **Elastic pool** · **Zone redundancy**

- Undo a bad data change from this morning
- Alert on unusual attempts to access the database
- Cut cost for many small databases with different peak times
- Raise the availability SLA

<details><summary>✅ Answer</summary>

- Undo a bad data change from this morning → **Point-in-time restore**. Point-in-time restore recovers a past state.
- Alert on unusual attempts to access the database → **Advanced Threat Protection**. Threat Protection detects anomalous access.
- Cut cost for many small databases with different peak times → **Elastic pool**. Pools share resources.
- Raise the availability SLA → **Zone redundancy**. The SLA increases with zone redundancy.

Restore, protect, pool, and zone redundancy.

📘 Source: [Describe Azure SQL services and capabilities](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-relational-database-offerings-azure/2-azure-sql)

</details>

## 33. `lp2m2-033`

A team builds a new cloud app on Azure SQL Database and can adapt its code. Which statement best explains why SQL Database suits them?

- **A.** It gives the team full operating system access
- **B.** It's fully compatible with every on-premises feature
- **C.** It's the one Azure option that supports SQL
- **D.** It's low-cost, low-admin, and the app design can adapt

<details><summary>💡 Hint</summary>

The team can change its code, so full compatibility isn't needed. What do they gain?

</details>

<details><summary>✅ Answer</summary>

**D.** It's low-cost, low-admin, and the app design can adapt

- A: OS access needs a VM.
- B: It isn't fully compatible with on-premises SQL Server.
- C: VMs and Managed Instance also support SQL.
- D: Correct. SQL Database is low-cost with minimal admin, used where the app design can accommodate required changes.

New cloud projects that can adapt → Azure SQL Database.

📘 Source: [Describe Azure SQL services and capabilities](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-relational-database-offerings-azure/2-azure-sql)

</details>

## 34. `lp2m2-034`

A compliance officer asks how Azure SQL Database helps with security and compliance. Which TWO features from Learn apply? (Select two.)

- **A.** Encryption of data at rest and in motion
- **B.** Turning off all logins to the database
- **C.** Auditing events to a storage account
- **D.** Storing passwords in plain text for easy recovery

<details><summary>💡 Hint</summary>

One feature records what happened, and the other protects the data itself.

</details>

<details><summary>✅ Answer</summary>

**A.** Encryption of data at rest and in motion  
**C.** Auditing events to a storage account

- A: Correct. SQL Database encrypts data at rest and in motion.
- B: Turning off logins isn't a described feature.
- C: Correct. Auditing tracks events and helps with compliance.
- D: Plain-text passwords would be insecure.

Auditing + encryption + Defender for SQL.

📘 Source: [Describe Azure SQL services and capabilities](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-relational-database-offerings-azure/2-azure-sql)

</details>

## 35. `lp2m2-035`

An admin asks Copilot in Azure, 'Why is my database slow today?' in the Azure portal. What does Learn say this feature does?

- **A.** Replaces the need for indexes on its tables
- **B.** Moves the database to Hyperscale automatically
- **C.** Answers natural language questions about it
- **D.** Rebuilds the database on new hardware

<details><summary>✅ Answer</summary>

**C.** Answers natural language questions about it

- A: Indexes are still needed.
- B: It doesn't change tiers automatically.
- C: Correct. Copilot in Azure with Azure SQL Database (preview) answers natural language questions, such as troubleshooting performance.
- D: Copilot doesn't rebuild databases.

Copilot in Azure: natural language help for your database.

📘 Source: [Describe Azure SQL services and capabilities](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-relational-database-offerings-azure/2-azure-sql)

</details>

## 36. `lp2m2-036`

A company runs PostgreSQL on-premises and wants to move to Azure quickly without big application changes. Which service fits?

- **A.** Azure Database for PostgreSQL
- **B.** Azure Cosmos DB for NoSQL
- **C.** Azure SQL Managed Instance
- **D.** Azure Table storage

<details><summary>✅ Answer</summary>

**A.** Azure Database for PostgreSQL

- A: Correct. Azure Database for PostgreSQL lets PostgreSQL apps move to Azure without significant changes.
- B: Cosmos DB is NoSQL.
- C: Azure SQL is SQL Server-based.
- D: Table storage is key-value.

PostgreSQL apps → Azure Database for PostgreSQL.

📘 Source: [Describe Azure services for open-source databases](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-relational-database-offerings-azure/3-azure-database-open-source)

</details>

## 37. `lp2m2-037`

Which MySQL edition is Azure Database for MySQL based on?

- **A.** Oracle Database
- **B.** MySQL Enterprise Edition
- **C.** MySQL Community Edition
- **D.** MySQL Standard Edition

<details><summary>💡 Hint</summary>

The managed service is based on the free, open-source edition.

</details>

<details><summary>✅ Answer</summary>

**C.** MySQL Community Edition

- A: Oracle is a different DBMS.
- B: Enterprise is a commercial edition.
- C: Correct. Azure Database for MySQL is based on the MySQL Community Edition.
- D: Standard is a commercial edition.

Azure Database for MySQL ← Community Edition.

📘 Source: [Describe Azure services for open-source databases](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-relational-database-offerings-azure/3-azure-database-open-source)

</details>

## 38. `lp2m2-038`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| PostgreSQL can store geometric data such as lines, circles and polygons. | ☐ |
| The MySQL Community edition is a paid commercial edition. | ☐ |
| Azure Database for MySQL requires you to manage the server hardware. | ☐ |

<details><summary>💡 Hint</summary>

Azure runs the hardware for a managed service. Is the open-source edition sold or free?

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| PostgreSQL can store geometric data such as lines, circles and polygons. | Yes | Learn says so. |
| The MySQL Community edition is a paid commercial edition. | No | Community is free; Standard and Enterprise are commercial. |
| Azure Database for MySQL requires you to manage the server hardware. | No | It's a PaaS service; Azure manages the hardware and patches. |

PostgreSQL geometry; MySQL Community is free; MySQL on Azure is PaaS.

📘 Source: [Describe Azure services for open-source databases](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-relational-database-offerings-azure/3-azure-database-open-source)

</details>

## 39. `lp2m2-039`

What is PostgreSQL's procedural language for writing stored procedures inside the database?

- **A.** PL/SQL
- **B.** KQL
- **C.** PL/pgSQL
- **D.** Transact-SQL

<details><summary>✅ Answer</summary>

**C.** PL/pgSQL

- A: PL/SQL is Oracle's.
- B: KQL is a query language for log analytics.
- C: Correct. PostgreSQL has its own procedural language, PL/pgSQL.
- D: T-SQL is SQL Server's dialect.

PostgreSQL → PL/pgSQL.

📘 Source: [Describe Azure services for open-source databases](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-relational-database-offerings-azure/3-azure-database-open-source)

</details>

## 40. `lp2m2-040`

A student has an Azure free account and wants to try Azure Database for MySQL Flexible Server. What does Learn say?

- **A.** It's free for 7 days
- **B.** It isn't available on a free account
- **C.** It can be used free for the first 12 months
- **D.** It's free forever with no limits

<details><summary>💡 Hint</summary>

The Azure free account has an introductory period for some services.

</details>

<details><summary>✅ Answer</summary>

**C.** It can be used free for the first 12 months

- A: Seven days is the default backup retention, not the free period.
- B: Learn says it's available free for 12 months.
- C: Correct. With an Azure free account, Flexible Server is free for 12 months.
- D: It isn't free forever.

Flexible Server: free for 12 months with an Azure free account.

📘 Source: [Describe Azure services for open-source databases](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-relational-database-offerings-azure/3-azure-database-open-source)

</details>

## 41. `lp2m2-041`

An admin needs to restore an Azure Database for MySQL server to its state from 20 days ago. Is this possible?

- **A.** Yes, any date at all, with no retention limit
- **B.** No, restores are limited to the last 24 hours
- **C.** Yes, if retention exceeds the 7-day default
- **D.** No, MySQL on Azure has no automatic backups

<details><summary>💡 Hint</summary>

20 days is longer than what you get out of the box. Is that setting fixed?

</details>

<details><summary>✅ Answer</summary>

**C.** Yes, if retention exceeds the 7-day default

- A: There's a 35-day maximum.
- B: Learn gives up to 35 days, not 24 hours.
- C: Correct. Point-in-time restore is available for up to 35 days, 7 days by default.
- D: Automatic backups are provided.

MySQL PITR: up to 35 days, 7 by default.

📘 Source: [Describe Azure services for open-source databases](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-relational-database-offerings-azure/3-azure-database-open-source)

</details>

## 42. `lp2m2-042`

A developer needs a relational database that also stores custom data types and can be extended with code modules. Which engine fits?

- **A.** PostgreSQL
- **B.** Azure Files
- **C.** MySQL Community
- **D.** Azure Table storage

<details><summary>💡 Hint</summary>

Custom types and extensions point to the more extensible of the two open-source engines.

</details>

<details><summary>✅ Answer</summary>

**A.** PostgreSQL

- A: Correct. PostgreSQL is object-relational, supports custom types and is extensible.
- B: Azure Files is file shares.
- C: MySQL is a simpler relational DBMS.
- D: Table storage is key-value.

Custom types + extensions → PostgreSQL.

📘 Source: [Describe Azure services for open-source databases](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-relational-database-offerings-azure/3-azure-database-open-source)

</details>

## 43. `lp2m2-043`

Which TWO benefits does Learn list for Azure Database for MySQL? (Select two.)

- **A.** Unlimited free usage on any subscription
- **B.** Automatic backups with point-in-time restore
- **C.** High availability features built in
- **D.** Full access to the server's operating system

<details><summary>✅ Answer</summary>

**B.** Automatic backups with point-in-time restore  
**C.** High availability features built in

- A: Pricing is pay-as-you-go.
- B: Correct. Automatic backups with PITR up to 35 days.
- C: Correct. High availability is built in.
- D: Azure manages the server; you don't get OS access.

HA, predictable performance, easy scaling, encryption, backups, compliance.

📘 Source: [Describe Azure services for open-source databases](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-relational-database-offerings-azure/3-azure-database-open-source)

</details>

## 44. `lp2m2-044`

Match each fact to the right database service.

Choices: **Azure Database for MySQL** · **Azure Database for PostgreSQL**

- Based on the Community Edition, popular for LAMP apps
- Query store saves query data in the azure_sys database
- Object-relational with custom data types
- Free, open-source edition popular for Linux web apps

<details><summary>💡 Hint</summary>

One engine is common in LAMP apps; the other is a hybrid that can store custom types.

</details>

<details><summary>✅ Answer</summary>

- Based on the Community Edition, popular for LAMP apps → **Azure Database for MySQL**. That's MySQL.
- Query store saves query data in the azure_sys database → **Azure Database for PostgreSQL**. That's PostgreSQL's query store.
- Object-relational with custom data types → **Azure Database for PostgreSQL**. PostgreSQL is object-relational.
- Free, open-source edition popular for Linux web apps → **Azure Database for MySQL**. MySQL Community has historically been popular for web apps on Linux.

MySQL: simple, LAMP. PostgreSQL: object-relational, extensible, query store.

📘 Source: [Describe Azure services for open-source databases](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-relational-database-offerings-azure/3-azure-database-open-source)

</details>

## 45. `lp2m2-045`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| You can keep using pgAdmin with Azure Database for PostgreSQL. | ☐ |
| Server backup and restore through pgAdmin works the same as on-premises. | ☐ |
| Azure Database for MySQL can require TLS connections. | ☐ |

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| You can keep using pgAdmin with Azure Database for PostgreSQL. | Yes | Learn says so. |
| Server backup and restore through pgAdmin works the same as on-premises. | No | Server-focused functions such as backup and restore aren't available, because Microsoft manages the server. |
| Azure Database for MySQL can require TLS connections. | Yes | Learn says connections can optionally require TLS. |

pgAdmin works, minus server-level operations; MySQL supports TLS.

📘 Source: [Describe Azure services for open-source databases](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-relational-database-offerings-azure/3-azure-database-open-source)

</details>

## 46. `lp2m2-046`

A team moves an on-premises PostgreSQL database that relies on a rare custom extension. What should they check first?

- **A.** Whether MySQL Community Edition is installed
- **B.** Whether the app also connects to Cosmos DB
- **C.** Whether Azure supports the extension
- **D.** Whether the database is written in T-SQL

<details><summary>💡 Hint</summary>

A managed service allows a fixed list of add-ons. What does this database depend on?

</details>

<details><summary>✅ Answer</summary>

**C.** Whether Azure supports the extension

- A: MySQL isn't involved.
- B: Cosmos DB isn't involved.
- C: Correct. Some on-premises PostgreSQL extensions aren't available; Azure supports a set of extensions.
- D: PostgreSQL uses PL/pgSQL, not T-SQL.

Check the extension list before migrating PostgreSQL.

📘 Source: [Describe Azure services for open-source databases](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-relational-database-offerings-azure/3-azure-database-open-source)

</details>

## 47. `lp2m2-047`

A DBA wants to see which queries users run against an Azure Database for PostgreSQL server to tune them. What does Learn describe?

- **A.** Use the MySQL server parameters page
- **B.** Enable query store and read qs_view
- **C.** Turn on an elastic pool for the server
- **D.** Read the Hyperscale tier's backup logs

<details><summary>💡 Hint</summary>

PostgreSQL has a feature that records what runs on the server, and you read it like a table.

</details>

<details><summary>✅ Answer</summary>

**B.** Enable query store and read qs_view

- A: MySQL parameters don't apply to PostgreSQL.
- B: Correct. Query store saves query information in azure_sys, viewed through query_store.qs_view.
- C: Elastic pools belong to Azure SQL Database.
- D: Hyperscale is an Azure SQL Database tier.

Tune PostgreSQL queries → query store (azure_sys).

📘 Source: [Describe Azure services for open-source databases](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-relational-database-offerings-azure/3-azure-database-open-source)

</details>

## 48. `lp2m2-048`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Some security and administration operations aren't available in Azure Database for MySQL because Azure manages the server. | ☐ |
| Flexible Server gives more granular control over configuration settings. | ☐ |
| Azure Database for PostgreSQL offers fewer availability benefits than the MySQL service. | ☐ |
| With Azure Database for MySQL, you apply the software patches yourself. | ☐ |

<details><summary>💡 Hint</summary>

A managed service gives up some admin operations but takes over patching.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Some security and administration operations aren't available in Azure Database for MySQL because Azure manages the server. | Yes | Learn says so. |
| Flexible Server gives more granular control over configuration settings. | Yes | Learn says so. |
| Azure Database for PostgreSQL offers fewer availability benefits than the MySQL service. | No | Learn: it provides the same availability, performance, scaling, security and admin benefits. |
| With Azure Database for MySQL, you apply the software patches yourself. | No | Learn: it scales without you managing hardware, software patches and other components. |

Managed server limits some admin; Flexible Server = more control; PostgreSQL matches MySQL benefits.

📘 Source: [Describe Azure services for open-source databases](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-relational-database-offerings-azure/3-azure-database-open-source)

</details>

## 49. `lp2m2-049`

Match each requirement to the right choice.

Choices: **Azure Database for MySQL** · **Azure Database for PostgreSQL** · **Azure SQL Database**

- Move a LAMP-stack web app's database with minimal changes
- Store polygons for a mapping app in a relational database
- New cloud app on the SQL Server engine
- Write stored procedures in PL/pgSQL

<details><summary>✅ Answer</summary>

- Move a LAMP-stack web app's database with minimal changes → **Azure Database for MySQL**. MySQL suits LAMP apps.
- Store polygons for a mapping app in a relational database → **Azure Database for PostgreSQL**. PostgreSQL stores geometric data.
- New cloud app on the SQL Server engine → **Azure SQL Database**. Azure SQL Database is SQL Server-based.
- Write stored procedures in PL/pgSQL → **Azure Database for PostgreSQL**. PL/pgSQL is PostgreSQL's language.

Pick by engine and features.

📘 Source: [Describe Azure services for open-source databases](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-relational-database-offerings-azure/3-azure-database-open-source)

</details>

## 50. `lp2m2-050`

Why does Azure offer managed MySQL and PostgreSQL services? Which TWO reasons match Learn? (Select two.)

- **A.** To remove the need for any database at all
- **B.** To replace SQL Server in every company
- **C.** To avoid big application changes
- **D.** To move existing apps quickly

<details><summary>💡 Hint</summary>

Think of a company that already runs these engines. What does it want from a migration?

</details>

<details><summary>✅ Answer</summary>

**C.** To avoid big application changes  
**D.** To move existing apps quickly

- A: Apps still need databases.
- B: Learn doesn't say they replace SQL Server.
- C: Correct. Without making significant changes to applications.
- D: Correct. The primary reason is to move on-premises apps to Azure quickly.

Move quickly, change little.

📘 Source: [Describe Azure services for open-source databases](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-relational-database-offerings-azure/3-azure-database-open-source)

</details>

---

Part of **DP-900 Prep**, a free course by Aryan Tripathi · [aryantripathi.dev/dp-900](https://aryantripathi.dev/dp-900) · Practice questions written from the public Microsoft Learn course DP-900T00. Not real exam questions. Not affiliated with Microsoft.
