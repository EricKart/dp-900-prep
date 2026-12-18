# Practice: LP3 · M1 Explore Azure Storage for nonrelational data

> 50 questions · try each one before opening the hint, then the answer · [lesson](../content/lessons/lp3m1.md) · [interactive version](https://aryantripathi.dev/dp-900/lp-3/explore-provision-deploy-non-relational-data-services-azure)

## 1. `lp3m1-001`

An app writes a log file by continually adding new entries to the end, never changing old ones. Which blob type fits?

- **A.** Page blob
- **B.** Block blob for large files
- **C.** Archive blob
- **D.** Append blob

<details><summary>✅ Answer</summary>

**D.** Append blob

- A: Page blobs suit random read/write, such as VM disks.
- B: Block blobs store large objects; append blobs are the append-optimized kind.
- C: Archive is an access tier, not a blob type.
- D: Correct. Append blobs are optimized for adding blocks to the end; existing blocks can't be updated.

Add to the end only → append blob.

📘 Source: [Explore Azure blob storage](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-non-relational-data-services-azure/2-azure-blob-storage)

</details>

## 2. `lp3m1-002`

Azure needs storage for a virtual machine's disk, with random reads and writes of small pages. Which blob type does Azure use?

- **A.** Cool blob
- **B.** Append blob
- **C.** Block blob
- **D.** Page blob

<details><summary>💡 Hint</summary>

Virtual disks need random access to small, fixed-size pieces.

</details>

<details><summary>✅ Answer</summary>

**D.** Page blob

- A: Cool is an access tier.
- B: Append blobs only add to the end.
- C: Block blobs suit large objects that change infrequently.
- D: Correct. Page blobs use 512-byte pages for random read/write and back VM disks.

VM disks → page blobs.

📘 Source: [Explore Azure blob storage](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-non-relational-data-services-azure/2-azure-blob-storage)

</details>

## 3. `lp3m1-003`

A photo app stores new images that users view often in the first week. Which access tier is the default and suits frequent access?

- **A.** Hot
- **B.** Archive
- **C.** Cool
- **D.** Cold

<details><summary>💡 Hint</summary>

Viewed often and recently created: which tier is made for frequent access?

</details>

<details><summary>✅ Answer</summary>

**A.** Hot

- A: Correct. Hot is the default tier for frequently accessed blobs.
- B: Archive is offline, for rarely needed historical data.
- C: Cool is for infrequent access.
- D: Cold is for rarely accessed data.

Frequent access, default → Hot.

📘 Source: [Explore Azure blob storage](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-non-relational-data-services-azure/2-azure-blob-storage)

</details>

## 4. `lp3m1-004`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Blobs are stored in containers in a storage account. | ☐ |
| Archive-tier blobs can be read immediately, in milliseconds. | ☐ |
| Microsoft Entra ID is the recommended sign-in method for Blob Storage. | ☐ |

<details><summary>💡 Hint</summary>

One tier is offline, so reading from it takes time.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Blobs are stored in containers in a storage account. | Yes | Learn says so. |
| Archive-tier blobs can be read immediately, in milliseconds. | No | Archive is offline; rehydration can take up to 15 hours. |
| Microsoft Entra ID is the recommended sign-in method for Blob Storage. | Yes | Learn recommends Entra ID with Azure RBAC. |

Containers hold blobs; archive is slow; Entra ID is recommended.

📘 Source: [Explore Azure blob storage](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-non-relational-data-services-azure/2-azure-blob-storage)

</details>

## 5. `lp3m1-005`

A bank must keep historical records that are rarely needed but mustn't be lost, at the lowest storage cost. Which tier fits?

- **A.** Archive
- **B.** Hot (default)
- **C.** Cold
- **D.** Cool

<details><summary>✅ Answer</summary>

**A.** Archive

- A: Correct. Archive gives the lowest storage cost for rarely needed historical data.
- B: Hot has the highest storage cost.
- C: Cold costs more to store than Archive.
- D: Cool costs more to store than Archive.

Lowest cost, rarely needed → Archive.

📘 Source: [Explore Azure blob storage](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-non-relational-data-services-azure/2-azure-blob-storage)

</details>

## 6. `lp3m1-006`

Backups are rarely accessed but must be retrievable in milliseconds when needed, and will be kept at least 90 days. Which tier fits?

- **A.** Archive
- **B.** Cold
- **C.** Hot
- **D.** Premium page blobs

<details><summary>💡 Hint</summary>

It must be readable right away, so the offline tier is out. Then look at the 90 days.

</details>

<details><summary>✅ Answer</summary>

**B.** Cold

- A: Archive retrieval can take up to 15 hours.
- B: Correct. Cold is for rarely accessed data that still needs fast retrieval; minimum 90 days.
- C: Hot costs more for rarely accessed data.
- D: Page blobs are a blob type, not an access tier.

Rare access + fast retrieval → Cold.

📘 Source: [Explore Azure blob storage](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-non-relational-data-services-azure/2-azure-blob-storage)

</details>

## 7. `lp3m1-007`

A team wants blobs to move automatically from Hot to Cool to Cold to Archive as they age, and be deleted when outdated. What should they configure?

- **A.** A page blob
- **B.** Read-access geo-redundant storage
- **C.** A virtual folder
- **D.** A lifecycle management policy

<details><summary>✅ Answer</summary>

**D.** A lifecycle management policy

- A: Page blobs are a blob type.
- B: RA-GRS is about redundancy, not tiering.
- C: Virtual folders are name prefixes.
- D: Correct. Lifecycle policies move blobs between tiers by days since modification and can delete them.

Automatic tiering and deletion → lifecycle management.

📘 Source: [Explore Azure blob storage](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-non-relational-data-services-azure/2-azure-blob-storage)

</details>

## 8. `lp3m1-008`

A user needs to read a report that was moved to the Archive tier. What must happen first?

- **A.** Convert the report into a page blob first
- **B.** Change its tier and wait for rehydration
- **C.** Create a new container and copy it there
- **D.** Download it directly from the Archive tier

<details><summary>💡 Hint</summary>

The file is offline. What has to happen before it can be read?

</details>

<details><summary>✅ Answer</summary>

**B.** Change its tier and wait for rehydration

- A: Blob type changes don't rehydrate data.
- B: Correct. You change the tier and the blob is rehydrated before you can read it.
- C: A new container doesn't bring the blob online.
- D: Archive blobs are offline and can't be read directly.

Archive → change tier → rehydrate → read.

📘 Source: [Explore Azure blob storage](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-non-relational-data-services-azure/2-azure-blob-storage)

</details>

## 9. `lp3m1-009`

Match each access tier to its minimum storage period from Learn.

Choices: **No minimum (default)** · **30 days** · **90 days** · **180 days**

- Hot
- Cool
- Cold
- Archive

<details><summary>✅ Answer</summary>

- Hot → **No minimum (default)**. Hot is the default, with no early-deletion minimum mentioned.
- Cool → **30 days**. Cool: minimum 30 days.
- Cold → **90 days**. Cold: minimum 90 days.
- Archive → **180 days**. Archive: minimum 180 days.

Cool 30, Cold 90, Archive 180.

📘 Source: [Explore Azure blob storage](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-non-relational-data-services-azure/2-azure-blob-storage)

</details>

## 10. `lp3m1-010`

A storage admin organizes blobs as sales/2026/jan/report.csv. Which TWO statements about these default virtual folders are true? (Select two.)

- **A.** Each folder can have its own permissions
- **B.** Folders support bulk move operations by default
- **C.** The folders are created by '/' characters in blob names
- **D.** You can't set folder-level access control on them

<details><summary>💡 Hint</summary>

These folders are only a naming trick. What can't you do with something that isn't real?

</details>

<details><summary>✅ Answer</summary>

**C.** The folders are created by '/' characters in blob names  
**D.** You can't set folder-level access control on them

- A: Folder-level permissions aren't possible on default virtual folders.
- B: Folder-level bulk operations aren't supported by default.
- C: Correct. Default folders are '/' characters in blob names.
- D: Correct. They're purely virtual, so no folder-level access control.

Default blob folders are name prefixes only.

📘 Source: [Explore Azure blob storage](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-non-relational-data-services-azure/2-azure-blob-storage)

</details>

## 11. `lp3m1-011`

Data is written to the Cool tier and moved to Hot after 10 days. What does Learn warn about?

- **A.** Cool data should stay 30 days to avoid penalties
- **B.** The blob turns into an append blob when moved
- **C.** Blobs can't move back from Cool to Hot
- **D.** Moving the blob to Hot deletes its contents

<details><summary>💡 Hint</summary>

Each cooler tier expects data to stay for a minimum time. How long is it for Cool?

</details>

<details><summary>✅ Answer</summary>

**A.** Cool data should stay 30 days to avoid penalties

- A: Correct. Cool data should remain at least 30 days to avoid early deletion penalties.
- B: Tier changes don't change the blob type.
- C: You can migrate a blob from Cool back to Hot.
- D: Moving tiers doesn't delete the blob.

Minimum periods matter: Cool 30 days.

📘 Source: [Explore Azure blob storage](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-non-relational-data-services-azure/2-azure-blob-storage)

</details>

## 12. `lp3m1-012`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| A block blob can contain up to 190.7 TiB. | ☐ |
| A page blob can hold up to 8 TiB. | ☐ |
| Append blobs support updating existing blocks. | ☐ |
| Lifecycle policies are based on how many users have downloaded a blob. | ☐ |

<details><summary>💡 Hint</summary>

Append blobs only grow at the end. Lifecycle rules look at the age of data.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| A block blob can contain up to 190.7 TiB. | Yes | 4,000 MiB × 50,000 blocks. |
| A page blob can hold up to 8 TiB. | Yes | Learn says so. |
| Append blobs support updating existing blocks. | No | You can only add blocks to the end. |
| Lifecycle policies are based on how many users have downloaded a blob. | No | Lifecycle policies are based on the number of days since modification. |

Block 190.7 TiB; page 8 TiB; append-only; lifecycle by days since modification.

📘 Source: [Explore Azure blob storage](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-non-relational-data-services-azure/2-azure-blob-storage)

</details>

## 13. `lp3m1-013`

Match each requirement to the redundancy option.

Choices: **LRS** · **ZRS** · **GRS** · **RA-GRS**

- Three copies in one datacenter, lowest protection
- Data stays available if one availability zone goes down
- Asynchronous copy to a secondary region far away
- Read from the secondary region before any failover

<details><summary>💡 Hint</summary>

One datacenter, several zones, a second region, or a second region you can read from?

</details>

<details><summary>✅ Answer</summary>

- Three copies in one datacenter, lowest protection → **LRS**. LRS keeps three copies in a single datacenter.
- Data stays available if one availability zone goes down → **ZRS**. ZRS spreads copies across three zones.
- Asynchronous copy to a secondary region far away → **GRS**. GRS replicates to a secondary region.
- Read from the secondary region before any failover → **RA-GRS**. Read access is RA-GRS (or RA-GZRS).

LRS → ZRS → GRS → RA-GRS: more protection and options.

📘 Source: [Explore Azure blob storage](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-non-relational-data-services-azure/2-azure-blob-storage)

</details>

## 14. `lp3m1-014`

A company stores large training videos that rarely change. Which TWO choices fit Learn's guidance? (Select two.)

- **A.** Store them as block blobs
- **B.** Use append blobs so they can be edited in place
- **C.** Use lifecycle policies to tier them as they age
- **D.** Store them as page blobs for random writes

<details><summary>💡 Hint</summary>

Large files that rarely change: choose the general-purpose blob type and a way to cut cost over time.

</details>

<details><summary>✅ Answer</summary>

**A.** Store them as block blobs  
**C.** Use lifecycle policies to tier them as they age

- A: Correct. Block blobs suit large objects that change infrequently.
- B: Append blobs can't update existing blocks.
- C: Correct. Lifecycle policies move aging blobs to cheaper tiers.
- D: Page blobs are for random read/write, such as VM disks.

Large, rarely changed → block blobs + lifecycle tiering.

📘 Source: [Explore Azure blob storage](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-non-relational-data-services-azure/2-azure-blob-storage)

</details>

## 15. `lp3m1-015`

A data team wants a data lake in Azure Storage with a real folder hierarchy for analytics tools. What must they enable on the storage account?

- **A.** Azure Files SMB protocol
- **B.** The Archive access tier
- **C.** The hierarchical namespace
- **D.** Append blobs for every file

<details><summary>💡 Hint</summary>

A blob container is normally flat. Which setting turns it into real folders?

</details>

<details><summary>✅ Answer</summary>

**C.** The hierarchical namespace

- A: SMB is for Azure Files shares.
- B: Archive is an access tier.
- C: Correct. Enabling the hierarchical namespace creates an ADLS Gen2 file system.
- D: Append blobs are a blob type.

ADLS Gen2 = hierarchical namespace on a storage account.

📘 Source: [Explore Azure Data Lake Storage Gen2](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-non-relational-data-services-azure/3-azure-data-lake-gen2)

</details>

## 16. `lp3m1-016`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Azure Data Lake Storage Gen2 is built into Azure Storage. | ☐ |
| Azure Databricks can't read data stored in Data Lake Storage Gen2. | ☐ |
| ADLS Gen2 doesn't support storage tiers or lifecycle management. | ☐ |

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Azure Data Lake Storage Gen2 is built into Azure Storage. | Yes | Learn says so. |
| Azure Databricks can't read data stored in Data Lake Storage Gen2. | No | Learn: systems like Azure Databricks can connect to ADLS Gen2. |
| ADLS Gen2 doesn't support storage tiers or lifecycle management. | No | It includes Blob Storage's tiers and lifecycle management. |

ADLS Gen2 keeps Blob features and adds a hierarchy.

📘 Source: [Explore Azure Data Lake Storage Gen2](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-non-relational-data-services-azure/3-azure-data-lake-gen2)

</details>

## 17. `lp3m1-017`

Which Microsoft Fabric storage layer does Learn say is built on top of Azure Data Lake Storage Gen2?

- **A.** Azure SQL Database
- **B.** Azure Table storage
- **C.** Microsoft OneLake
- **D.** Azure Files shares

<details><summary>💡 Hint</summary>

It's the single data lake that comes with every Fabric tenant.

</details>

<details><summary>✅ Answer</summary>

**C.** Microsoft OneLake

- A: SQL Database is relational.
- B: Table storage is key-value.
- C: Correct. Fabric tenants automatically provision OneLake, built on ADLS Gen2.
- D: Azure Files is file shares.

OneLake sits on ADLS Gen2.

📘 Source: [Explore Azure Data Lake Storage Gen2](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-non-relational-data-services-azure/3-azure-data-lake-gen2)

</details>

## 18. `lp3m1-018`

Analysts in one team may read the /finance folder but not write to it, while engineers can write. Which ADLS Gen2 feature allows this per-folder control?

- **A.** Lifecycle management policies
- **B.** Page blobs for each folder
- **C.** POSIX-compliant ACLs
- **D.** Read-access geo-redundancy

<details><summary>💡 Hint</summary>

Permissions on a folder, with read and write set separately. This comes from the Unix world.

</details>

<details><summary>✅ Answer</summary>

**C.** POSIX-compliant ACLs

- A: Lifecycle policies move or delete blobs by age.
- B: Page blobs are a blob type.
- C: Correct. The hierarchical namespace enables POSIX ACLs on individual files and folders.
- D: RA-GRS is about reading a secondary region.

File/folder permissions → POSIX ACLs.

📘 Source: [Explore Azure Data Lake Storage Gen2](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-non-relational-data-services-azure/3-azure-data-lake-gen2)

</details>

## 19. `lp3m1-019`

A company upgrades an existing storage account to a hierarchical namespace, then wants to go back. What does Learn say?

- **A.** It reverts automatically after 30 days
- **B.** It can be reverted at any time
- **C.** The upgrade is one-way and can't be reverted
- **D.** It can be undone by changing the access tier

<details><summary>✅ Answer</summary>

**C.** The upgrade is one-way and can't be reverted

- A: There's no automatic revert.
- B: Learn says the upgrade is one-way.
- C: Correct. After upgrading, you can't revert to a flat namespace.
- D: Access tiers don't affect the namespace.

Hierarchical namespace upgrade = one-way.

📘 Source: [Explore Azure Data Lake Storage Gen2](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-non-relational-data-services-azure/3-azure-data-lake-gen2)

</details>

## 20. `lp3m1-020`

Which TWO things does ADLS Gen2 combine, according to Learn? (Select two.)

- **A.** Blob scalability and cost control
- **B.** Graph database traversal features
- **C.** A relational SQL query engine
- **D.** A hierarchical file system

<details><summary>💡 Hint</summary>

One half comes from object storage, the other from how folders work on a disk.

</details>

<details><summary>✅ Answer</summary>

**A.** Blob scalability and cost control  
**D.** A hierarchical file system

- A: Correct. Scalability and cost control, including tiers and lifecycle management.
- B: It isn't a graph database.
- C: ADLS Gen2 isn't a relational engine.
- D: Correct. A hierarchical file system compatible with analytics systems.

Blob economics + file-system hierarchy.

📘 Source: [Explore Azure Data Lake Storage Gen2](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-non-relational-data-services-azure/3-azure-data-lake-gen2)

</details>

## 21. `lp3m1-021`

A team needs both broad Azure RBAC roles on the storage account and fine-grained execute permissions on one folder of scripts. Which statement is correct?

- **A.** ACLs give folder permissions separate from RBAC
- **B.** Page blobs alone support execute permissions
- **C.** RBAC alone can grant execute on one folder
- **D.** Default blob virtual folders support this

<details><summary>✅ Answer</summary>

**A.** ACLs give folder permissions separate from RBAC

- A: Correct. POSIX ACLs on the hierarchical namespace are separate from the broader RBAC model.
- B: Blob type isn't what enables ACLs.
- C: Learn describes ACLs, not RBAC, for per-folder execute permissions.
- D: Default virtual folders don't support folder-level access control.

RBAC = broad; ACLs = fine-grained on files and folders.

📘 Source: [Explore Azure Data Lake Storage Gen2](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-non-relational-data-services-azure/3-azure-data-lake-gen2)

</details>

## 22. `lp3m1-022`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| You can enable the hierarchical namespace when you first create the storage account. | ☐ |
| After upgrading to a hierarchical namespace, you can switch back to a flat namespace. | ☐ |
| ACLs in ADLS Gen2 support read, write and execute permissions. | ☐ |
| ADLS Gen2 is a separate service from Azure Storage. | ☐ |

<details><summary>💡 Hint</summary>

Gen2 is a capability of a storage account. The upgrade goes in one direction.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| You can enable the hierarchical namespace when you first create the storage account. | Yes | Or upgrade later. |
| After upgrading to a hierarchical namespace, you can switch back to a flat namespace. | No | The upgrade is one-way. |
| ACLs in ADLS Gen2 support read, write and execute permissions. | Yes | Learn says so. |
| ADLS Gen2 is a separate service from Azure Storage. | No | It's built into Azure Storage. |

Enable at creation or upgrade (one-way); RWX ACLs; built into Storage.

📘 Source: [Explore Azure Data Lake Storage Gen2](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-non-relational-data-services-azure/3-azure-data-lake-gen2)

</details>

## 23. `lp3m1-023`

Match each statement to the feature it describes.

Choices: **Hierarchical namespace** · **POSIX ACLs** · **Lifecycle management** · **OneLake**

- Turns a storage account into a Data Lake Storage Gen2 file system
- Read, write and execute permissions on individual folders
- Moves aging data to cheaper tiers automatically
- Fabric's lake built on ADLS Gen2

<details><summary>💡 Hint</summary>

Real folders, permissions, ageing data, or Fabric's lake?

</details>

<details><summary>✅ Answer</summary>

- Turns a storage account into a Data Lake Storage Gen2 file system → **Hierarchical namespace**. Enabling the hierarchical namespace.
- Read, write and execute permissions on individual folders → **POSIX ACLs**. ACLs give fine-grained permissions.
- Moves aging data to cheaper tiers automatically → **Lifecycle management**. Lifecycle management works in ADLS Gen2 too.
- Fabric's lake built on ADLS Gen2 → **OneLake**. OneLake is built on ADLS Gen2.

Namespace, ACLs, lifecycle and OneLake.

📘 Source: [Explore Azure Data Lake Storage Gen2](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-non-relational-data-services-azure/3-azure-data-lake-gen2)

</details>

## 24. `lp3m1-024`

A company starts using Microsoft Fabric. What does it get automatically as the central repository for analytics data?

- **A.** An Azure Files share
- **B.** OneLake, the tenant's data lake
- **C.** A Cosmos DB account
- **D.** An Azure SQL Managed Instance

<details><summary>💡 Hint</summary>

There is one per organization, created automatically, and shared by every Fabric workload.

</details>

<details><summary>✅ Answer</summary>

**B.** OneLake, the tenant's data lake

- A: Azure Files isn't Fabric's lake.
- B: Correct. OneLake comes automatically with every Fabric tenant.
- C: Cosmos DB isn't automatically provisioned.
- D: Managed Instance isn't provisioned by Fabric.

Every Fabric tenant → OneLake.

📘 Source: [Explore Microsoft OneLake in Fabric](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-non-relational-data-services-azure/3a-one-lake)

</details>

## 25. `lp3m1-025`

A Windows user wants to browse OneLake data like normal folders on their PC. Which tool does Learn mention?

- **A.** OneLake file explorer
- **B.** Azure Storage Explorer
- **C.** pgAdmin
- **D.** SQL Server Management Studio

<details><summary>💡 Hint</summary>

They want it to look like folders in Windows. The tool is named after the lake.

</details>

<details><summary>✅ Answer</summary>

**A.** OneLake file explorer

- A: Correct. You can navigate OneLake from Windows with OneLake file explorer.
- B: Learn names OneLake file explorer for this.
- C: pgAdmin manages PostgreSQL.
- D: SSMS manages SQL Server.

Browse OneLake on Windows → OneLake file explorer.

📘 Source: [Explore Microsoft OneLake in Fabric](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-non-relational-data-services-azure/3a-one-lake)

</details>

## 26. `lp3m1-026`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| OneLake is built on Azure Data Lake Storage Gen2. | ☐ |
| Each department creates its own separate OneLake. | ☐ |
| OneLake accepts structured tables but no unstructured files. | ☐ |

<details><summary>💡 Hint</summary>

One organization has one lake, and a lake accepts any kind of file.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| OneLake is built on Azure Data Lake Storage Gen2. | Yes | Learn says so. |
| Each department creates its own separate OneLake. | No | There's one OneLake for the organization; teams use workspaces. |
| OneLake accepts structured tables but no unstructured files. | No | OneLake supports any type of file, structured or unstructured. |

One lake per tenant on ADLS Gen2, for any file type.

📘 Source: [Explore Microsoft OneLake in Fabric](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-non-relational-data-services-azure/3a-one-lake)

</details>

## 27. `lp3m1-027`

Several analytics engines need the same sales tables. How does OneLake avoid extra copies?

- **A.** Engines share data without copies
- **B.** Engines read from Excel exports of the data
- **C.** Tables are converted to XML for each engine
- **D.** Each engine copies the tables nightly

<details><summary>💡 Hint</summary>

Everyone reads the same stored data. How many copies does that need?

</details>

<details><summary>✅ Answer</summary>

**A.** Engines share data without copies

- A: Correct. OneLake lets you use the same data across engines without movement or duplication.
- B: Engines read OneLake directly.
- C: OneLake uses open formats like Delta Parquet.
- D: Copying is what OneLake avoids.

One copy, many engines.

📘 Source: [Explore Microsoft OneLake in Fabric](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-non-relational-data-services-azure/3a-one-lake)

</details>

## 28. `lp3m1-028`

Which table formats does Learn say OneLake stores tables in?

- **A.** Page blobs and append blobs
- **B.** Delta Parquet or Iceberg
- **C.** CSV or XML text files
- **D.** Avro or JSON documents

<details><summary>💡 Hint</summary>

Both are open table formats used in modern lakehouses.

</details>

<details><summary>✅ Answer</summary>

**B.** Delta Parquet or Iceberg

- A: Page blobs are a blob type, not a table format.
- B: Correct. OneLake stores tables in Delta Parquet or Iceberg, open formats.
- C: CSV and XML aren't OneLake's table formats.
- D: Learn names Delta Parquet and Iceberg.

OneLake tables: Delta Parquet or Iceberg.

📘 Source: [Explore Microsoft OneLake in Fabric](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-non-relational-data-services-azure/3a-one-lake)

</details>

## 29. `lp3m1-029`

Marketing and Finance both want to manage their own data items in Fabric, but under one organization-wide lake with governance. What does Learn describe?

- **A.** Workspaces for distributed ownership
- **B.** A separate data lake for every report
- **C.** Separate Fabric tenants per department
- **D.** Turning off governance for each team

<details><summary>✅ Answer</summary>

**A.** Workspaces for distributed ownership

- A: Correct. Workspaces let parts of the organization manage their data, within governance boundaries.
- B: OneLake replaces multiple separate lakes.
- C: One tenant shares one OneLake.
- D: Governance boundaries are maintained.

Distributed ownership through workspaces.

📘 Source: [Explore Microsoft OneLake in Fabric](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-non-relational-data-services-azure/3a-one-lake)

</details>

## 30. `lp3m1-030`

An existing app already uses ADLS Gen2 SDKs. Which TWO OneLake facts help it work with Fabric data? (Select two.)

- **A.** OneLake supports existing ADLS Gen2 APIs and SDKs
- **B.** OneLake stores tables in open formats
- **C.** OneLake stores data as relational SQL tables alone
- **D.** OneLake requires a custom proprietary API

<details><summary>💡 Hint</summary>

One fact is about familiar programming interfaces; the other is about how tables are saved.

</details>

<details><summary>✅ Answer</summary>

**A.** OneLake supports existing ADLS Gen2 APIs and SDKs  
**B.** OneLake stores tables in open formats

- A: Correct. OneLake supports existing ADLS Gen2 APIs and SDKs.
- B: Correct. Delta Parquet and Iceberg are open formats many tools read.
- C: It supports any type of file, not just SQL tables.
- D: Learn says it's compatible with existing APIs.

Open and compatible: ADLS Gen2 APIs + open table formats.

📘 Source: [Explore Microsoft OneLake in Fabric](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-non-relational-data-services-azure/3a-one-lake)

</details>

## 31. `lp3m1-031`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Before OneLake, organizations often created multiple data lakes for different groups. | ☐ |
| OneLake is provisioned manually by each user. | ☐ |
| OneLake serves as the central repository for analytics data. | ☐ |

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Before OneLake, organizations often created multiple data lakes for different groups. | Yes | Learn says so. |
| OneLake is provisioned manually by each user. | No | Fabric provisions it automatically for the tenant. |
| OneLake serves as the central repository for analytics data. | Yes | Learn says so. |

One automatic, central lake replaces many.

📘 Source: [Explore Microsoft OneLake in Fabric](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-non-relational-data-services-azure/3a-one-lake)

</details>

## 32. `lp3m1-032`

A company wants to replace its office file server with cloud network shares that users map like a normal drive. Which service fits?

- **A.** Azure Files
- **B.** Azure Cosmos DB
- **C.** Azure Table storage
- **D.** Page blobs

<details><summary>💡 Hint</summary>

Users want a mapped network drive without a server in the office.

</details>

<details><summary>✅ Answer</summary>

**A.** Azure Files

- A: Correct. Azure Files creates cloud-based network file shares.
- B: Cosmos DB is a NoSQL database.
- C: Table storage is key-value.
- D: Page blobs back VM disks.

Cloud network shares → Azure Files.

📘 Source: [Explore Azure Files](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-non-relational-data-services-azure/4-azure-files)

</details>

## 33. `lp3m1-033`

Which file-sharing protocol does Learn say works across Windows, Linux and macOS for Azure Files?

- **A.** HTTP Range
- **B.** FTP
- **C.** SMB
- **D.** NFS

<details><summary>💡 Hint</summary>

One protocol works on all three systems; the other is mainly for Linux and macOS.

</details>

<details><summary>✅ Answer</summary>

**C.** SMB

- A: HTTP isn't one of the two file-sharing protocols listed.
- B: FTP isn't one of the two protocols listed.
- C: Correct. SMB is used across Windows, Linux and macOS.
- D: NFS shares are for Linux clients.

Cross-platform shares → SMB.

📘 Source: [Explore Azure Files](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-non-relational-data-services-azure/4-azure-files)

</details>

## 34. `lp3m1-034`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Azure Files can remove the need for on-premises file server hardware. | ☐ |
| NFS Azure file shares are supported on Windows clients. | ☐ |
| Files can be added to Azure Files through the portal alone. | ☐ |

<details><summary>💡 Hint</summary>

One of the protocols isn't available on Windows clients. Files can be added in several ways.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Azure Files can remove the need for on-premises file server hardware. | Yes | Learn: eliminate hardware costs and maintenance. |
| NFS Azure file shares are supported on Windows clients. | No | NFS shares aren't supported on Windows. |
| Files can be added to Azure Files through the portal alone. | No | You can also use tools such as AzCopy. |

No hardware; NFS isn't for Windows; AzCopy works.

📘 Source: [Explore Azure Files](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-non-relational-data-services-azure/4-azure-files)

</details>

## 35. `lp3m1-035`

Linux servers need an NFS share in Azure Files. What does Learn say is required?

- **A.** The SSD tier and a VNet endpoint
- **B.** A Cosmos DB account for the share
- **C.** A Windows file server running in Azure
- **D.** The HDD tier and a public internet endpoint

<details><summary>✅ Answer</summary>

**A.** The SSD tier and a VNet endpoint

- A: Correct. NFS shares need the SSD tier and a private or service endpoint in a virtual network.
- B: Cosmos DB isn't involved.
- C: No Windows server is needed.
- D: NFS requires SSD and VNet-based access.

NFS → SSD tier + VNet endpoint.

📘 Source: [Explore Azure Files](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-non-relational-data-services-azure/4-azure-files)

</details>

## 36. `lp3m1-036`

Branch offices want fast local access to shared files while keeping the master copy in Azure Files. Which service does Learn mention?

- **A.** Point-in-time restore
- **B.** Azure Data Explorer
- **C.** Lifecycle management
- **D.** Azure File Sync

<details><summary>💡 Hint</summary>

A local copy for speed and a central master: which service keeps them matched?

</details>

<details><summary>✅ Answer</summary>

**D.** Azure File Sync

- A: PITR restores databases.
- B: Data Explorer queries logs and telemetry.
- C: Lifecycle management tiers blobs.
- D: Correct. Azure File Sync synchronizes locally cached copies with Azure Files.

Local cache + cloud master → Azure File Sync.

📘 Source: [Explore Azure Files](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-non-relational-data-services-azure/4-azure-files)

</details>

## 37. `lp3m1-037`

Match each Azure Files fact to its value from Learn.

Choices: **4 TiB** · **2,000** · **256 TiB** · **5 PiB**

- Maximum size of a single file
- Concurrent handles per file or directory
- Maximum data per SSD account (provisioned v2)
- Maximum data per HDD pay-as-you-go account

<details><summary>💡 Hint</summary>

Put the sizes in order: a single file is smaller than a share, and a share is smaller than an account.

</details>

<details><summary>✅ Answer</summary>

- Maximum size of a single file → **4 TiB**. The maximum single file size is 4 TiB.
- Concurrent handles per file or directory → **2,000**. Up to 2,000 concurrent handles.
- Maximum data per SSD account (provisioned v2) → **256 TiB**. Up to 256 TiB for SSD accounts.
- Maximum data per HDD pay-as-you-go account → **5 PiB**. Up to 5 PiB for HDD accounts.

4 TiB per file; 2,000 handles; 256 TiB SSD; 5 PiB HDD.

📘 Source: [Explore Azure Files](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-non-relational-data-services-azure/4-azure-files)

</details>

## 38. `lp3m1-038`

A media firm needs the highest throughput for its Azure file shares and accepts a higher price. Which media tier fits?

- **A.** Cool
- **B.** SSD
- **C.** HDD
- **D.** Archive

<details><summary>✅ Answer</summary>

**B.** SSD

- A: Cool is a blob access tier.
- B: Correct. The SSD tier offers greater throughput at a higher rate.
- C: HDD is cheaper but lower throughput.
- D: Archive is a blob access tier.

Greater throughput → SSD tier.

📘 Source: [Explore Azure Files](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-non-relational-data-services-azure/4-azure-files)

</details>

## 39. `lp3m1-039`

An admin plans Azure Files for a mixed office. Which TWO statements are correct? (Select two.)

- **A.** NFS shares work on Windows clients
- **B.** A single file can be up to 10 PiB
- **C.** Quotas can limit share size
- **D.** SMB works from Windows and macOS

<details><summary>💡 Hint</summary>

Sizes can be capped, and one protocol works on more systems. Check the other options against the limits.

</details>

<details><summary>✅ Answer</summary>

**C.** Quotas can limit share size  
**D.** SMB works from Windows and macOS

- A: NFS isn't supported on Windows.
- B: The maximum single file size is 4 TiB.
- C: Correct. You can set quotas below the maximum.
- D: Correct. SMB works across Windows, Linux and macOS.

Quotas, SMB everywhere, NFS on Linux, 4 TiB files.

📘 Source: [Explore Azure Files](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-non-relational-data-services-azure/4-azure-files)

</details>

## 40. `lp3m1-040`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| File shares on a local network scale well as users spread across many sites. | ☐ |
| Azure Files data can be spread across any number of shares in a storage account. | ☐ |
| HDD and SSD are the two media tiers for Azure Files. | ☐ |
| Azure Files is created as a separate service outside any storage account. | ☐ |

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| File shares on a local network scale well as users spread across many sites. | No | Learn says on-premises shares don't scale well across many users or sites. |
| Azure Files data can be spread across any number of shares in a storage account. | Yes | Learn says so. |
| HDD and SSD are the two media tiers for Azure Files. | Yes | Learn says so. |
| Azure Files is created as a separate service outside any storage account. | No | You create Azure File storage in a storage account. |

Cloud shares scale; many shares per account; HDD/SSD; storage account.

📘 Source: [Explore Azure Files](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-non-relational-data-services-azure/4-azure-files)

</details>

## 41. `lp3m1-041`

An app stores customer profiles as key/value rows in a NoSQL table inside an Azure storage account. Which service is this?

- **A.** Azure Files shares
- **B.** Azure Data Factory
- **C.** Azure SQL Database
- **D.** Azure Table Storage

<details><summary>💡 Hint</summary>

Key/value rows inside a storage account: relational services and file shares don't fit.

</details>

<details><summary>✅ Answer</summary>

**D.** Azure Table Storage

- A: Azure Files provides file shares.
- B: Data Factory builds pipelines.
- C: SQL Database is relational.
- D: Correct. Table Storage is a NoSQL key/value store in Azure Storage.

NoSQL key/value tables in Azure Storage → Table Storage.

📘 Source: [Explore Azure Tables](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-non-relational-data-services-azure/5-azure-tables)

</details>

## 42. `lp3m1-042`

What two parts make up the unique key of each row in Azure Table Storage?

- **A.** Partition key and row key
- **B.** Index and view
- **C.** Container and blob name
- **D.** Primary key and foreign key

<details><summary>✅ Answer</summary>

**A.** Partition key and row key

- A: Correct. The key combines the partition key and the row key.
- B: Table Storage has no views.
- C: Containers and blobs are Blob Storage concepts.
- D: Table Storage has no foreign keys.

Unique key = partition key + row key.

📘 Source: [Explore Azure Tables](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-non-relational-data-services-azure/5-azure-tables)

</details>

## 43. `lp3m1-043`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Azure Table Storage tables support foreign keys and stored procedures. | ☐ |
| A timestamp column records when a row was modified. | ☐ |
| Columns can vary between rows in the same table. | ☐ |

<details><summary>💡 Hint</summary>

This is a NoSQL store. Relational features are left out, but rows can differ.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Azure Table Storage tables support foreign keys and stored procedures. | No | They have no foreign keys, relationships, stored procedures or views. |
| A timestamp column records when a row was modified. | Yes | Learn says so. |
| Columns can vary between rows in the same table. | Yes | Table Storage holds semi-structured data. |

No relational objects; timestamp; flexible columns.

📘 Source: [Explore Azure Tables](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-non-relational-data-services-azure/5-azure-tables)

</details>

## 44. `lp3m1-044`

An app knows both the partition key and row key of the row it needs. Which kind of query can it run quickly?

- **A.** A full table scan
- **B.** A JOIN query
- **C.** A range query across partitions
- **D.** A point query

<details><summary>💡 Hint</summary>

With both keys known, how many rows can match?

</details>

<details><summary>✅ Answer</summary>

**D.** A point query

- A: A full scan is what keys help avoid.
- B: Table Storage doesn't support relational joins.
- C: Range queries fetch contiguous rows in a partition.
- D: Correct. Point queries identify a single row using both keys.

Both keys → point query.

📘 Source: [Explore Azure Tables](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-non-relational-data-services-azure/5-azure-tables)

</details>

## 45. `lp3m1-045`

A customer table stores each customer's several phone numbers and addresses in one row. How does Learn describe this design?

- **A.** Fully normalized relational data
- **B.** Data split across several linked tables
- **C.** Data stored as page blobs in a container
- **D.** Denormalized: one row per whole entity

<details><summary>💡 Hint</summary>

Everything about one customer is in a single row, duplicates included. Is that the opposite of splitting it up?

</details>

<details><summary>✅ Answer</summary>

**D.** Denormalized: one row per whole entity

- A: Normalization splits data across tables.
- B: Linked tables are a relational design.
- C: Page blobs are for VM disks.
- D: Correct. Table Storage data is usually denormalized, with each row holding the entire entity.

Whole entity per row → denormalized.

📘 Source: [Explore Azure Tables](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-non-relational-data-services-azure/5-azure-tables)

</details>

## 46. `lp3m1-046`

A team needs Table-style key/value storage with global distribution and automatic secondary indexes. What does Learn suggest?

- **A.** Azure SQL Managed Instance
- **B.** Azure Files NFS
- **C.** Azure Table Storage alone
- **D.** Azure Cosmos DB for Table

<details><summary>✅ Answer</summary>

**D.** Azure Cosmos DB for Table

- A: Managed Instance is relational.
- B: Azure Files is file shares.
- C: Table Storage doesn't add those features.
- D: Correct. Cosmos DB for Table offers higher performance, global distribution and automatic secondary indexes.

Table API + global + secondary indexes → Cosmos DB for Table.

📘 Source: [Explore Azure Tables](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-non-relational-data-services-azure/5-azure-tables)

</details>

## 47. `lp3m1-047`

Match each Table Storage concept to its description.

Choices: **Partition key** · **Row key** · **Point query** · **Range query**

- Groups related rows into the same partition
- Unique within a partition and sets the storage order
- Fetches exactly one row
- Fetches a contiguous block of rows in a partition

<details><summary>✅ Answer</summary>

- Groups related rows into the same partition → **Partition key**. PartitionKey groups related rows.
- Unique within a partition and sets the storage order → **Row key**. Rows are stored in row key order.
- Fetches exactly one row → **Point query**. Point queries return a single row.
- Fetches a contiguous block of rows in a partition → **Range query**. Range queries use the row key order.

Keys organize rows; queries use them.

📘 Source: [Explore Azure Tables](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-non-relational-data-services-azure/5-azure-tables)

</details>

## 48. `lp3m1-048`

Queries on a huge orders table are slow because each search scans many rows. What does Learn suggest including in the search criteria?

- **A.** A foreign key
- **B.** A stored procedure
- **C.** A view name
- **D.** The partition key

<details><summary>💡 Hint</summary>

Searching everything is slow. Which key narrows the search to one group of rows?

</details>

<details><summary>✅ Answer</summary>

**D.** The partition key

- A: Table Storage has no foreign keys.
- B: Table Storage has no stored procedures.
- C: Table Storage has no views.
- D: Correct. Including the partition key narrows the data examined and reduces I/O.

Narrow searches with the partition key.

📘 Source: [Explore Azure Tables](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-non-relational-data-services-azure/5-azure-tables)

</details>

## 49. `lp3m1-049`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| A table in Table Storage can contain any number of partitions. | ☐ |
| Partitions in Table Storage are fixed in size once they're created. | ☐ |
| Rows in the same partition are stored in row key order. | ☐ |
| Azure Table Storage stores fully structured relational data. | ☐ |

<details><summary>💡 Hint</summary>

Partitions grow as data is added. Within one, rows are kept in sequence.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| A table in Table Storage can contain any number of partitions. | Yes | Learn says so. |
| Partitions in Table Storage are fixed in size once they're created. | No | Partitions are independent and can grow or shrink. |
| Rows in the same partition are stored in row key order. | Yes | Learn says so. |
| Azure Table Storage stores fully structured relational data. | No | It stores semi-structured data. |

Any number of independent partitions; row key order; semi-structured.

📘 Source: [Explore Azure Tables](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-non-relational-data-services-azure/5-azure-tables)

</details>

## 50. `lp3m1-050`

A developer coming from SQL Server designs an Azure Table Storage table. Which TWO differences should they expect? (Select two.)

- **A.** Every row has the same fixed schema
- **B.** Rows can have different columns
- **C.** There are no relationships or views
- **D.** Foreign keys enforce referential integrity

<details><summary>💡 Hint</summary>

Think about what a NoSQL table leaves out compared with SQL Server.

</details>

<details><summary>✅ Answer</summary>

**B.** Rows can have different columns  
**C.** There are no relationships or views

- A: Table Storage doesn't require a fixed schema.
- B: Correct. Columns can vary between rows.
- C: Correct. No foreign keys, relationships, stored procedures or views.
- D: Table Storage has no foreign keys.

Flexible columns, no relational objects.

📘 Source: [Explore Azure Tables](https://learn.microsoft.com/en-us/training/modules/explore-provision-deploy-non-relational-data-services-azure/5-azure-tables)

</details>

---

Part of **DP-900 Prep**, a free course by Aryan Tripathi · [aryantripathi.dev/dp-900](https://aryantripathi.dev/dp-900) · Practice questions written from the public Microsoft Learn course DP-900T00. Not real exam questions. Not affiliated with Microsoft.
