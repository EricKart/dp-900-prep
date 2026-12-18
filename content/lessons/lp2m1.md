# LP2 · M1: Explore fundamental relational data concepts

> **Learning path 2:** Explore relational data in Azure · **Skill area 2:** Identify considerations for relational data on Azure (20–25%) · about 30 min on Microsoft Learn  
> Study it interactively at [aryantripathi.dev/dp-900](https://aryantripathi.dev/dp-900/lp-2/explore-relational-data-offerings)

Relational databases have been the default for decades for good reasons. You'll learn tables, keys and normalization, read and write simple SQL, and see what views, stored procedures and indexes are for.

**In this lesson**

1. [Understand relational data](#understand-relational-data)
2. [Understand normalization](#understand-normalization)
3. [Explore SQL](#explore-sql)
4. [Describe database objects](#describe-database-objects)

## Understand relational data

📘 Microsoft Learn: [Understand relational data](https://learn.microsoft.com/en-us/training/modules/explore-relational-data-offerings/2-understand-relational-data)

A relational table is a **neat register**: one **row per thing** (one customer, one product) and the **same columns for every row**. Each column only accepts the **right kind of value**: dates in the date column, whole numbers in the quantity column.

```mermaid
---
title: From a thing to a table
---
flowchart LR
    E["Entity<br/>customer"] --> T["Table<br/>Customer"]
    T --> R["Row<br/>one customer"]
    T --> C["Column<br/>one attribute"]
    C --> D["Datatype<br/>text, number, date"]
    C --> N["NULL<br/>allowed or not"]
```

**Key facts**

- In a relational database you model collections of **entities** as **tables**. An entity is anything you record information about, typically important **objects and events**.
- Retail example: tables for **customers, products, orders** and **line items** within an order.
- A table contains **rows**; each row represents a **single instance** of an entity.
- Relational tables are a format for **structured data**: each row has the **same columns**, though some columns can be empty (**NULL**), such as MiddleName.
- Each column stores data of a specific **datatype**: text (fixed or variable length) for Email, **decimal** for Price, **integer** for Quantity, **date/time** for OrderDate.
- Available datatypes depend on the database system, but **ANSI standard datatypes** are supported by most systems.

| Column | Likely datatype |
|---|---|
| Customer.Email | Character (text), fixed or variable length |
| Product.Price | Decimal numeric |
| Order.Quantity | Integer numeric |
| Order.OrderDate | Date/time |

> [!WARNING]
> **Exam traps**
>
> - Every row has the **same columns**, but a column can be **NULL** for some rows.
> - One row = **one instance** of the entity.
> - Datatypes vary by system, but **ANSI** defines standard ones most support.

## Understand normalization

📘 Microsoft Learn: [Understand normalization](https://learn.microsoft.com/en-us/training/modules/explore-relational-data-offerings/3-normalization)

Normalization is **decluttering a messy spreadsheet**: put customers on one sheet, products on another, and in the order sheet just write the **customer's ID** instead of copying their whole address every time. Change the address once, and every order sees it.

<!-- widget: NormalizeSheet -->

```mermaid
---
title: Splitting one messy sheet
---
flowchart LR
    S["One big sheet<br/>customer details repeated<br/>on every order"] --> C["Customer<br/>CustomerID is the<br/>primary key"]
    S --> P["Product<br/>ProductID is the<br/>primary key"]
    S --> O["Order<br/>CustomerID is a<br/>foreign key"]
    O --> L["LineItem<br/>OrderNo + ItemNo is a<br/>composite key"]
    C -->|"1 to many"| O
    P -->|"1 to many"| L
```

**Key facts**

- **Normalization** is a schema design process that **minimizes data duplication** and **enforces data integrity**.
- Practical rules: **separate each entity into its own table**; **each discrete attribute into its own column**; **uniquely identify each row with a primary key**; **use foreign key columns to link** related entities.
- Un-normalized example: a sales spreadsheet repeats customer and product details for each item, and **combines** name and address (or product and price) in the same cells.
- Storing each instance once removes duplication: to change a customer's address you modify **one row**.
- Separate columns ensure each value has an **appropriate data type** (decimal prices, integer quantities) and give **granularity** for querying (filter customers by city).
- A **primary key** uniquely identifies each instance; when one entity references another, the related primary key is stored as a **foreign key**.
- An RDBMS can enforce **referential integrity**: a foreign key value must have a matching primary key (no orders for nonexistent customers).
- A **composite key** is based on a unique combination of **multiple columns**, such as OrderNo + ItemNo for a line item.

| Term | Meaning | Example |
|---|---|---|
| Primary key | Uniquely identifies each row | Customer.ID |
| Foreign key | Stores the primary key of a related row | Order.Customer → Customer.ID |
| Composite key | Key made of several columns | LineItem: OrderNo + ItemNo |
| Referential integrity | Foreign keys must match existing primary keys | No orders for nonexistent customers |

> [!WARNING]
> **Exam traps**
>
> - Normalization **minimizes duplication** and **enforces integrity**.
> - Primary key identifies; **foreign key references**.
> - Composite key = **multiple columns** together are unique.

## Explore SQL

📘 Microsoft Learn: [Explore SQL](https://learn.microsoft.com/en-us/training/modules/explore-relational-data-offerings/4-query-with-sql)

### SQL statement types (DDL, DCL, DML) and dialects

SQL has three toolboxes. **DDL** builds the shelves (CREATE, ALTER, DROP). **DCL** hands out the keys (GRANT, DENY, REVOKE). **DML** moves the stock on the shelves (SELECT, INSERT, UPDATE, DELETE).

```mermaid
---
title: Which kind of SQL statement?
---
flowchart TD
    Q{"What do you<br/>want to do?"}
    Q -->|"Build or change<br/>the structure"| D["DDL<br/>CREATE, ALTER,<br/>DROP, RENAME"]
    Q -->|"Give or take<br/>away permission"| C["DCL<br/>GRANT, DENY, REVOKE"]
    Q -->|"Work with the rows"| M["DML<br/>SELECT, INSERT,<br/>UPDATE, DELETE"]
```

**Key facts**

- **SQL (Structured Query Language)** is the standard language for relational database management systems. Used by SQL Server, Azure SQL Database, Managed Instance, SQL on VMs, MySQL, PostgreSQL and Oracle.
- Standardized by **ANSI (1986)** and **ISO (1987)**; vendors add proprietary extensions, creating **dialects**.
- **Transact-SQL (T-SQL)**: SQL Server and Azure SQL. **PL/pgSQL**: PostgreSQL. **PL/SQL**: Oracle. T-SQL adds extensions for **stored procedures, triggers** and managing user accounts.
- **DDL** creates, modifies and removes objects: **CREATE, ALTER, DROP, RENAME**. DROP permanently removes an object and all its rows.
- **DCL** manages access: **GRANT, DENY, REVOKE**. Generally used by DBAs.
- **DML** manipulates rows: **SELECT, INSERT, UPDATE, DELETE**.
- **NOT NULL** columns are **mandatory**. Each table **should** have a primary key, though SQL doesn't enforce this.
- Common datatypes: **INT** (integer), **DECIMAL**, **VARCHAR** (variable-length character data).
- **Copilot in Azure** can generate T-SQL for Azure SQL Database from natural language.

| Group | Purpose | Statements |
|---|---|---|
| DDL | Create, modify, remove objects | CREATE, ALTER, DROP, RENAME |
| DCL | Manage permissions | GRANT, DENY, REVOKE |
| DML | Work with rows | SELECT, INSERT, UPDATE, DELETE |

> [!WARNING]
> **Exam traps**
>
> - **DROP** (DDL) removes the **object**; **DELETE** (DML) removes **rows**.
> - GRANT/DENY/REVOKE = **DCL**.
> - T-SQL → SQL Server/Azure SQL; PL/pgSQL → PostgreSQL; PL/SQL → Oracle.

### Querying with SQL: SELECT, WHERE, ORDER BY, JOIN, INSERT, UPDATE, DELETE

Querying is **asking the register a question**: SELECT says **which columns**, FROM says **which table**, WHERE says **which rows**, ORDER BY says **in what order**, and JOIN **connects two registers** using the key they share.

**Key facts**

- **SELECT * FROM Customer WHERE City = 'Seattle'** returns all columns for Seattle customers; list column names to return a **subset**.
- Rows don't come back in any specific sequence; add **ORDER BY** to sort.
- **JOIN** retrieves data from multiple tables; a typical join condition matches a **foreign key** to its **primary key**. Table **aliases** (o, c) shorten names.
- **ORDER** is a reserved word in T-SQL, so the Order table is written as **[Order]**.
- **UPDATE Customer SET Address = '...' WHERE ID = 1** changes only matching rows.
- **DELETE FROM Product WHERE ID = 162** removes matching rows.
- Without a **WHERE** clause, UPDATE modifies **every row** and DELETE removes **every row**. SQL has **no 'are you sure?' prompt**.
- **INSERT INTO Product(ID, Name, Price) VALUES (99, 'Drill', 4.99)** adds a row; T-SQL allows several value lists in one statement.

| Clause | Does |
|---|---|
| SELECT | Chooses columns (* = all) |
| FROM | Chooses the table |
| WHERE | Filters rows |
| ORDER BY | Sorts results |
| JOIN … ON | Combines tables, usually foreign key = primary key |

> [!WARNING]
> **Exam traps**
>
> - UPDATE or DELETE **without WHERE** affects **every row**.
> - Results have **no guaranteed order** without ORDER BY.
> - [Order] needs brackets because ORDER is a **reserved keyword**.

## Describe database objects

📘 Microsoft Learn: [Describe database objects](https://learn.microsoft.com/en-us/training/modules/explore-relational-data-offerings/5-database-objects)

A **view** is a **saved window** onto tables. A **stored procedure** is a **saved recipe** you run with different ingredients. An **index** is the **index at the back of a book**: jump straight to the page instead of reading every page.

```mermaid
---
title: View, procedure or index?
---
flowchart TD
    Q{"What do you need?"}
    Q -->|"A saved query that<br/>looks like a table"| V["View"]
    Q -->|"SQL that runs on command,<br/>with parameters"| P["Stored procedure"]
    Q -->|"Find rows faster"| I["Index"]
    I --> C["Cost: INSERT, UPDATE and<br/>DELETE do extra work"]
```

**Key facts**

- Besides tables, databases contain structures that **optimize organization**, **encapsulate programmatic actions** and **improve speed of access**: views, stored procedures and indexes.
- A **view** is a **virtual table** based on the results of a **SELECT** query, a window on rows in one or more tables. You query and filter it like a table.
- A **stored procedure** defines SQL statements that run **on command**, encapsulating programmatic logic. It can take **parameters** (for example @ProductID, @NewName) and is run with **EXEC**.
- An **index** helps you search for data, like the index of a book. It stores a **sorted copy** of a column's data with **pointers** to the rows, in a **tree-based structure** the query optimizer uses.
- For small tables the optimizer may **ignore** an index; for large tables indexes can **dramatically** improve query performance.
- You can create **many indexes**, but they **consume storage** and must be maintained on every **insert, update and delete**, which can slow those operations. Strike a **balance**.

| Object | What it is | Created with |
|---|---|---|
| View | Virtual table from a SELECT | CREATE VIEW Deliveries AS SELECT … |
| Stored procedure | Saved SQL run on command, with parameters | CREATE PROCEDURE RenameProduct …; EXEC RenameProduct 201, 'Spanner' |
| Index | Sorted copy of a column with pointers to rows | CREATE INDEX idx_ProductName ON Product(Name) |

> [!WARNING]
> **Exam traps**
>
> - A view stores the **query**, not a separate copy of the data.
> - Indexes speed up **reads** but cost **storage** and slow **writes**.
> - Stored procedures run with **EXEC** and can take **parameters**.

## Check yourself

- **Practice questions:** [lp2m1 on GitHub](../../practice/lp2m1.md), or [on the site](https://aryantripathi.dev/dp-900/lp-2/explore-relational-data-offerings/practice) with hints and saved progress
- **Cheat sheet:** [Learning path 2](../cheatsheets/lp2.md)
- **Hands-on lab:** [lp2-attendance-sql](../../labs/lp2-attendance-sql/README.md)

---

Part of **DP-900 Prep**, a free course by Aryan Tripathi · [aryantripathi.dev/dp-900](https://aryantripathi.dev/dp-900) · Written from the public Microsoft Learn course DP-900T00. Not affiliated with Microsoft.
