# LP3 · M1: Explore Azure Storage for nonrelational data

> **Learning path 3:** Explore non-relational data in Azure · **Skill area 3:** Describe considerations for working with non-relational data on Azure (15–20%) · about 41 min on Microsoft Learn  
> Study it interactively at [aryantripathi.dev/dp-900](https://aryantripathi.dev/dp-900/lp-3/explore-provision-deploy-non-relational-data-services-azure)

Not everything belongs in a table with fixed columns. This module covers the Azure stores for files and simple key-value data: Blob Storage, Data Lake Storage Gen2, OneLake, Azure Files and Azure Tables.

**In this lesson**

1. [Explore Azure blob storage](#explore-azure-blob-storage)
2. [Explore Azure Data Lake Storage Gen2](#explore-azure-data-lake-storage-gen2)
3. [Explore Microsoft OneLake in Fabric](#explore-microsoft-onelake-in-fabric)
4. [Explore Azure Files](#explore-azure-files)
5. [Explore Azure Tables](#explore-azure-tables)

## Explore Azure blob storage

📘 Microsoft Learn: [Explore Azure blob storage](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-non-relational-data-services-azure/2-azure-blob-storage)

Blob Storage is a **giant warehouse for files**. Containers are the **aisles**. Things you use daily sit at the front (**hot**), older boxes move to the back (**cool**, **cold**), and the oldest go to an **off-site vault** (**archive**) that takes hours to fetch from.

```mermaid
---
title: Which blob type and tier?
---
flowchart TD
    A["Storage account"] --> C["Container"]
    C --> Q{"What is the file for?"}
    Q -->|"Images, video,<br/>backups"| B["Block blob"]
    Q -->|"Virtual disks,<br/>random reads and writes"| P["Page blob"]
    Q -->|"Logs that only grow"| L["Append blob"]
    B --> T{"How often is it read?"}
    T -->|"Often"| H["Hot"]
    T -->|"Seldom"| O["Cool or cold"]
    T -->|"Almost never,<br/>can wait hours"| R["Archive"]
```

**Key facts**

- Azure Blob Storage stores **massive amounts of unstructured data** as **blobs**; apps read and write them with the **blob storage API**.
- Blobs live in **containers** in a storage account. You control read/write access **at the container level**. **Microsoft Entra ID** authentication with **Azure RBAC** is the recommended sign-in method.
- Virtual folders use a **“/”** in blob names; by default they're **purely virtual**, so no folder-level access control or bulk operations.
- **Block blobs**: sets of blocks (each up to **4,000 MiB**), up to **190.7 TiB**; best for discrete, large objects that **change infrequently**.
- **Page blobs**: fixed **512-byte pages**, optimized for **random read and write**, up to **8 TiB**; Azure uses them for **virtual machine disks**.
- **Append blobs**: block blobs optimized for **append**; you can only add blocks to the end (each up to **4 MiB**), max just over **195 GiB**.
- Tiers: **Hot** (default, frequent access), **Cool** (infrequent, min **30 days**), **Cold** (rarely accessed but needs fast retrieval, min **90 days**), **Archive** (lowest cost, min **180 days**, offline, up to **15 hours** to rehydrate).
- To read an archived blob you change its tier to Hot, Cool or Cold; it's **rehydrated** first.
- **Lifecycle management policies** move blobs Hot → Cool → Cold → Archive based on **days since modification**, and can **delete** outdated blobs.
- Redundancy: **LRS** (3 copies in one datacenter), **ZRS** (three zones), **GRS/GZRS** (asynchronous copy to a secondary region), **RA-GRS/RA-GZRS** (read from the secondary before failover).

| Blob type | Organized as | Best for |
|---|---|---|
| Block blob | Blocks up to 4,000 MiB; up to 190.7 TiB | Large files that change infrequently |
| Page blob | 512-byte pages; up to 8 TiB | Random read/write, VM disks |
| Append blob | Blocks up to 4 MiB added to the end; ~195 GiB | Logs and other append-only data |

> [!WARNING]
> **Exam traps**
>
> - Page blobs back **VM disks**. Append blobs can't update existing blocks.
> - Minimum days: Cool **30**, Cold **90**, Archive **180**. Archive reads can take up to **15 hours**.
> - Default virtual folders are **just name prefixes**: no folder-level permissions.

## Explore Azure Data Lake Storage Gen2

📘 Microsoft Learn: [Explore Azure Data Lake Storage Gen2](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-non-relational-data-services-azure/3-azure-data-lake-gen2)

Data Lake Storage Gen2 is Blob Storage with **real folders**. Turn on the **hierarchical namespace** and folders become proper folders with their own **permissions**, which analytics tools like Databricks expect.

```mermaid
---
title: What the hierarchical namespace changes
---
flowchart LR
    B["Blob Storage<br/>flat: folders are only<br/>part of the name"] -->|"turn on the hierarchical<br/>namespace, one way only"| D["Data Lake Storage Gen2<br/>real folders"]
    D --> R["Rename or move a folder<br/>in one step"]
    D --> P["Permissions on folders<br/>and files"]
    D --> A["Read by Fabric,<br/>Databricks and other engines"]
```

**Key facts**

- **Azure Data Lake Storage Gen2** is a cloud-scale data lake **built into Azure Storage**.
- It combines Blob Storage's **scalability and cost control** (tiers, lifecycle management) with a **hierarchical file system** compatible with major analytics systems.
- **Azure Databricks** can connect to it to process huge volumes of data. **OneLake** in Fabric is built on top of ADLS Gen2.
- The hierarchical namespace enables **POSIX-compliant ACLs**: fine-grained **read, write and execute** permissions on individual files and folders, separate from Azure RBAC.
- To create an ADLS Gen2 file system, **enable the hierarchical namespace** on a storage account, at creation or by **upgrading** an existing account.
- Upgrading is **one-way**: you can't revert to a flat namespace.

> [!WARNING]
> **Exam traps**
>
> - ADLS Gen2 = Blob Storage + **hierarchical namespace**.
> - Upgrade to a hierarchical namespace is **one-way**.
> - ACLs give **file- and folder-level** permissions, separate from RBAC.

## Explore Microsoft OneLake in Fabric

📘 Microsoft Learn: [Explore Microsoft OneLake in Fabric](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-non-relational-data-services-azure/3a-one-lake)

OneLake is **one shared lake for the whole company**, like one big company drive. Every Fabric tenant gets it automatically, teams get their own **workspaces** in it, and every engine can use the **same data without copying it**.

```mermaid
---
title: One lake, many engines
---
flowchart LR
    T["Fabric tenant"] --> O["OneLake<br/>one per organization"]
    O --> W1["Workspace: Sales"]
    O --> W2["Workspace: Finance"]
    W1 --> E["Spark, SQL, Power BI<br/>read the same copy"]
    W2 --> E
    S["ADLS Gen2, Amazon S3"] -.->|"shortcut, no copy"| O
```

**Key facts**

- Microsoft Fabric **automatically provisions OneLake**, built on **Azure Data Lake Storage Gen2**.
- OneLake is a **single, unified, logical data lake** for the whole organization; it comes with **every Fabric tenant** and is the **central repository** for analytics data.
- It supports **any type of file**, structured or unstructured, and lets multiple analytical engines use the same data **without data movement or duplication**.
- **Organization-wide**: before OneLake, multiple lakes for different groups were common; now one lake is shared.
- **Distributed ownership**: teams create **workspaces** in the tenant to manage their own data items, within **governance boundaries**.
- **Open and compatible**: tables are stored in **Delta Parquet or Iceberg** format, and existing **ADLS Gen2 APIs and SDKs** work.
- **Easy to navigate** from Windows with **OneLake file explorer**.

> [!WARNING]
> **Exam traps**
>
> - One OneLake **per tenant**, created **automatically**.
> - Tables: **Delta Parquet or Iceberg** (open formats).
> - Same data across engines **without copies**.

## Explore Azure Files

📘 Microsoft Learn: [Explore Azure Files](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-non-relational-data-services-azure/4-azure-files)

Azure Files is the **office shared drive, moved to the cloud**. People and apps map it like a normal network drive, but there's **no file server** to buy or maintain.

```mermaid
---
title: A shared drive in the cloud
---
flowchart TD
    S["File share<br/>in a storage account"] --> Q{"Which protocol?"}
    Q -->|"Windows, macOS, Linux"| M["SMB"]
    Q -->|"Linux, premium tier"| N["NFS"]
    M --> U["Many VMs and people<br/>open the same files"]
    N --> U
    F["Azure File Sync"] -->|"keeps a local<br/>server in step"| S
```

**Key facts**

- File shares let you store a file on one computer and grant access to others; on-premises this doesn't scale well across many users or sites.
- **Azure Files** creates **cloud-based network shares**, eliminating **hardware costs and maintenance**, with high availability and scalable storage.
- Created in a **storage account**: up to **256 TiB** (SSD, provisioned v2) or **5 PiB** (HDD, pay-as-you-go) per account. Max single file **4 TiB**; quotas can limit share size. Up to **2,000 concurrent handles** per file or directory.
- Upload with the **portal** or **AzCopy**; **Azure File Sync** synchronizes locally cached copies.
- Media tiers: **HDD** and **SSD** (greater throughput, higher cost).
- Protocols: **SMB** (Windows, Linux, macOS) and **NFS** (Linux clients; not supported on Windows). NFS needs the **SSD tier** and access through a **private endpoint or service endpoint** in a virtual network.

| Protocol | Clients | Requirements |
|---|---|---|
| SMB | Windows, Linux, macOS | — |
| NFS | Linux (not Windows) | SSD tier + private or service endpoint in a VNet |

> [!WARNING]
> **Exam traps**
>
> - NFS shares: **Linux only**, **SSD tier**, VNet endpoint.
> - Max single file **4 TiB**; 2,000 concurrent handles per file/directory.
> - Azure File Sync syncs **local cached copies** with Azure Files.

## Explore Azure Tables

📘 Microsoft Learn: [Explore Azure Tables](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-non-relational-data-services-azure/5-azure-tables)

Azure Table storage is a **huge filing cabinet**. The **partition key** picks the **drawer**, the **row key** picks the **folder in that drawer**. Know both and you find one folder instantly; know just the drawer and you can flip through a range.

```mermaid
---
title: How a row is found
---
flowchart LR
    T["Table"] --> P1["Partition<br/>PartitionKey = Customer1"]
    T --> P2["Partition<br/>PartitionKey = Customer2"]
    P1 --> R["RowKey<br/>unique in its partition,<br/>rows kept in this order"]
    R --> V["Properties<br/>can differ per row"]
    Q["PartitionKey + RowKey"] -->|"point query, fastest"| R
```

**Key facts**

- **Azure Table Storage** is a **NoSQL** solution with tables of **key/value** items; each item is a row with columns for its fields.
- Concepts also apply to **Azure Cosmos DB for Table**, a newer service with higher performance, **global distribution** and **automatic secondary indexes**.
- It isn't like a relational table: it stores **semi-structured** data. Every row needs a **unique key** (partition key + row key) and a **timestamp** records modifications; otherwise **columns can vary**.
- No **foreign keys, relationships, stored procedures or views**.
- Data is usually **denormalized**: each row holds the whole entity (several phone numbers and addresses).
- **Partitions** group related rows by **PartitionKey**. Partitions are independent, can grow or shrink, and a table can have any number of them.
- Including the partition key in a search **narrows** the data examined and reduces **I/O**.
- Rows within a partition are stored in **row key order**, enabling **point queries** (one row) and **range queries** (a contiguous block).

| Query type | Uses | Returns |
|---|---|---|
| Point query | Partition key + row key | A single row |
| Range query | Partition key + a range of row keys | A contiguous block of rows in one partition |

> [!WARNING]
> **Exam traps**
>
> - Key = **partition key + row key**.
> - Table storage is **semi-structured** and **denormalized**; no foreign keys or views.
> - Cosmos DB for Table adds **global distribution** and **automatic secondary indexes**.

## Check yourself

- **Practice questions:** [lp3m1 on GitHub](../../practice/lp3m1.md), or [on the site](https://aryantripathi.dev/dp-900/lp-3/explore-provision-deploy-non-relational-data-services-azure/practice) with hints and saved progress
- **Cheat sheet:** [Learning path 3](../cheatsheets/lp3.md)
- **Microsoft Learn exercise:** [Explore Azure Storage](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-non-relational-data-services-azure/6-exercise-azure-storage)
- **Hands-on lab:** [lp3-auction-cosmos](../../labs/lp3-auction-cosmos/README.md)

---

Part of **DP-900 Prep**, a free course by Aryan Tripathi · [aryantripathi.dev/dp-900](https://aryantripathi.dev/dp-900) · Written from the public Microsoft Learn course DP-900T00. Not affiliated with Microsoft.
