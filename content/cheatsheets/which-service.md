# Which service, tool or setting?

> One table for the whole DP-900 syllabus: the need as the exam phrases it, the answer, and what people confuse it with.  
> Practise these at [aryantripathi.dev/dp-900](https://aryantripathi.dev/dp-900).

## Core data concepts (LP1)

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

## Relational data (LP2)

| You need… | Answer | Don't confuse with |
|---|---|---|
| Remove duplication, enforce integrity | Normalization | Denormalization adds duplication |
| Key that points at another table | Foreign key | Primary key identifies the row |
| CREATE / ALTER / DROP | DDL | DELETE is DML (rows) |
| GRANT / DENY / REVOKE | DCL | Permissions, not data |
| Saved SELECT you query like a table | View | Stored procedure = saved logic with parameters |
| Faster searches on a big table | Index | Costs storage and slows writes |
| Full OS control, lift and shift | SQL Server on Azure VMs (IaaS) | You patch everything |
| Near-100% compatible, managed | Azure SQL Managed Instance | Best for most migrations |
| New cloud app, fully managed | Azure SQL Database | Not fully on-premises compatible |
| Databases with different peak times share resources | Elastic pool | Serverless pauses one database |
| LAMP stack app | Azure Database for MySQL | PostgreSQL = object-relational |

## Non-relational data (LP3)

| You need… | Answer | Don't confuse with |
|---|---|---|
| VM disks, random read/write | Page blobs | Append blobs only add to the end |
| Rarely read, hours of delay OK, cheapest | Archive tier | Cold = rare but fast retrieval |
| Folder ACLs on a lake | Data Lake Storage Gen2 (hierarchical namespace) | Upgrade is one-way |
| One lake for the whole Fabric tenant | OneLake | Built on ADLS Gen2 |
| Cloud SMB/NFS shares | Azure Files | NFS: Linux, SSD tier |
| Key/value by PartitionKey + RowKey | Azure Table Storage | Cosmos DB for Table adds global distribution |
| Set partition key, throughput, TTL | Cosmos DB container | Account holds databases |
| Most widely used consistency | Session | Strong = latest write every read |
| Pay per RU, intermittent traffic, one region | Serverless | Multi-region needs provisioned |
| Native JSON + SQL-like queries | Cosmos DB for NoSQL | Formerly the SQL API |
| Graph: vertices and edges | Cosmos DB for Apache Gremlin | Cassandra = column-family |

## Analytics workloads (LP4)

| You need… | Answer | Don't confuse with |
|---|---|---|
| Query data in S3 without copying | OneLake shortcut | Mirroring = continuous replica |
| Continuously replicate Azure SQL into OneLake | Mirroring | No pipeline authoring |
| Low-code Power Query transformations | Dataflows Gen2 | Pipelines orchestrate activities |
| Live events from Event Hubs or Kafka | Eventstream | Lands in Lakehouse or Eventhouse |
| T-SQL, strong schema, many users | Fabric Warehouse | Lakehouse = mixed data, Spark, ML |
| Facts + dimensions | Star schema | Snowflake adds hierarchy tables |
| Instant reaction to each event | Stream processing | Batch latency is hours |
| No separate batch layer, replay the stream | Kappa architecture | Lambda keeps both layers |
| Alerts that act on live data | Activator | Real-time hub = catalog |
| Query an Eventhouse | KQL | Not CQL or MQL |
| Build models and reports on Windows | Power BI Desktop | Service = publish, share, refresh |
| Trend over time | Line chart | Pie = share of a total |
| Two measures, correlation | Scatter plot | Bar = compare categories |
| What drives a metric | Key influencers | Decomposition tree = drill path |

---

Part of **DP-900 Prep**, a free course by Aryan Tripathi · [aryantripathi.dev/dp-900](https://aryantripathi.dev/dp-900) · Written from the public Microsoft Learn course DP-900T00. Not affiliated with Microsoft.
