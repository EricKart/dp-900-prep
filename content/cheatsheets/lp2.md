# LP2 cheat sheet: Explore relational data in Azure

> Skill area 2 (20–25% of the exam) · one page to review before the exam · full lessons in [content/lessons](../lessons/) · practise at [aryantripathi.dev/dp-900](https://aryantripathi.dev/dp-900/lp-2)

## Which one?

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

## Must remember

### M1: Explore fundamental relational data concepts

- Every row has the **same columns**, but a column can be **NULL** for some rows.
- One row = **one instance** of the entity.
- Datatypes vary by system, but **ANSI** defines standard ones most support.
- Normalization **minimizes duplication** and **enforces integrity**.
- Primary key identifies; **foreign key references**.
- Composite key = **multiple columns** together are unique.
- **DROP** (DDL) removes the **object**; **DELETE** (DML) removes **rows**.
- GRANT/DENY/REVOKE = **DCL**.
- T-SQL → SQL Server/Azure SQL; PL/pgSQL → PostgreSQL; PL/SQL → Oracle.
- UPDATE or DELETE **without WHERE** affects **every row**.
- Results have **no guaranteed order** without ORDER BY.
- [Order] needs brackets because ORDER is a **reserved keyword**.
- A view stores the **query**, not a separate copy of the data.
- Indexes speed up **reads** but cost **storage** and slow **writes**.
- Stored procedures run with **EXEC** and can take **parameters**.

Lesson: [lp2m1](../lessons/lp2m1.md) · Practice: [lp2m1](../../practice/lp2m1.md)

### M2: Explore relational database services in Azure

- VM = **IaaS**; Managed Instance and SQL Database = **PaaS**.
- Highest compatibility without managing a VM → **Managed Instance**.
- The VM SLA covers the **VM**, not SQL Server itself.
- Elastic pool = **shared resources** across databases with different peak times.
- Serverless can **pause** when inactive (General Purpose).
- Point-in-time restore recovers a database to **any point in the past** (within retention).
- Azure Database for MySQL is based on the **Community** edition.
- PITR: up to **35 days**, **7 days** by default.
- PostgreSQL query store saves data in **azure_sys**.

Lesson: [lp2m2](../lessons/lp2m2.md) · Practice: [lp2m2](../../practice/lp2m2.md)

---

Part of **DP-900 Prep**, a free course by Aryan Tripathi · [aryantripathi.dev/dp-900](https://aryantripathi.dev/dp-900) · Written from the public Microsoft Learn course DP-900T00. Not affiliated with Microsoft.
