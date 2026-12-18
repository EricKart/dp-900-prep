# Practice: LP2 · M1 Explore fundamental relational data concepts

> 65 questions · try each one before opening the hint, then the answer · [lesson](../content/lessons/lp2m1.md) · [interactive version](https://aryantripathi.dev/dp-900/lp-2/explore-relational-data-offerings)

## 1. `lp2m1-001`

In a retail database, each row of the Customer table holds the data for one customer. What does each row represent?

- **A.** One instance of the Customer entity
- **B.** One attribute (column) of the entity
- **C.** The datatype definition for the table
- **D.** An index entry on the Customer table

<details><summary>💡 Hint</summary>

The table is about customers in general. What is one row about?

</details>

<details><summary>✅ Answer</summary>

**A.** One instance of the Customer entity

- A: Correct. Each row represents a single instance of the entity.
- B: Columns hold attributes; rows hold instances.
- C: Datatypes define what a column can store.
- D: An index is a separate structure for faster searches.

Row = one instance of the entity.

📘 Source: [Understand relational data](https://learn.microsoft.com/en-us/training/modules/explore-relational-data-offerings/2-understand-relational-data)

</details>

## 2. `lp2m1-002`

Some customers have no middle name. In a Customer table with a MiddleName column, what does that column contain for those customers?

- **A.** The text 'none'
- **B.** A zero
- **C.** A copy of the first name
- **D.** NULL (no value)

<details><summary>✅ Answer</summary>

**D.** NULL (no value)

- A: The text 'none' is a value, not NULL.
- B: Zero is a value, not an empty column.
- C: Copying another column would be wrong data.
- D: Correct. A column can be empty (NULL) when a value is missing or unknown.

Missing or unknown values → NULL.

📘 Source: [Understand relational data](https://learn.microsoft.com/en-us/training/modules/explore-relational-data-offerings/2-understand-relational-data)

</details>

## 3. `lp2m1-003`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Relational tables are a format for structured data. | ☐ |
| Each row in a relational table can have different columns. | ☐ |
| Entities are limited to physical objects, not events. | ☐ |

<details><summary>💡 Hint</summary>

In a relational table every row has the same columns. An entity can also be something that happens.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Relational tables are a format for structured data. | Yes | Learn says so. |
| Each row in a relational table can have different columns. | No | Each row has the same columns; some values can be NULL. |
| Entities are limited to physical objects, not events. | No | Learn: entities are typically important objects and events, such as orders. |

Structured, same columns per row, entities are objects or events.

📘 Source: [Understand relational data](https://learn.microsoft.com/en-us/training/modules/explore-relational-data-offerings/2-understand-relational-data)

</details>

## 4. `lp2m1-004`

A developer is creating a column to store product prices such as 9.99. Which datatype does Learn suggest?

- **A.** Integer numeric
- **B.** Date/time
- **C.** Decimal numeric
- **D.** Binary large object

<details><summary>💡 Hint</summary>

The price has digits after the point.

</details>

<details><summary>✅ Answer</summary>

**C.** Decimal numeric

- A: Integers can't hold the .99 part.
- B: Date/time stores dates, not prices.
- C: Correct. Learn: a Price column might store decimal numeric data.
- D: A BLOB stores binary files like images.

Prices → decimal; quantities → integer; dates → date/time.

📘 Source: [Understand relational data](https://learn.microsoft.com/en-us/training/modules/explore-relational-data-offerings/2-understand-relational-data)

</details>

## 5. `lp2m1-005`

Match each column to the datatype Learn suggests for it.

Choices: **Character (text)** · **Decimal numeric** · **Integer numeric** · **Date/time**

- Customer.Email
- Product.Price
- Order.Quantity
- Order.OrderDate

<details><summary>💡 Hint</summary>

Words, prices, whole counts or calendar values?

</details>

<details><summary>✅ Answer</summary>

- Customer.Email → **Character (text)**. Email is character-based text.
- Product.Price → **Decimal numeric**. Prices need decimals.
- Order.Quantity → **Integer numeric**. Quantities are whole numbers.
- Order.OrderDate → **Date/time**. Dates are stored as date/time values.

Choose the datatype that fits the values.

📘 Source: [Understand relational data](https://learn.microsoft.com/en-us/training/modules/explore-relational-data-offerings/2-understand-relational-data)

</details>

## 6. `lp2m1-006`

A team designs a retail database. Which set of tables matches Learn's example?

- **A.** Scanned images of every paper receipt
- **B.** A single table of JSON order documents
- **C.** One spreadsheet with every sale on a row
- **D.** Customers, products, orders, line items

<details><summary>💡 Hint</summary>

Each kind of thing gets its own table, including the individual lines inside an order.

</details>

<details><summary>✅ Answer</summary>

**D.** Customers, products, orders, line items

- A: Receipt images are unstructured data.
- B: JSON documents are semi-structured, not relational tables.
- C: A single spreadsheet is the un-normalized design Learn starts from.
- D: Correct. Learn's retail example uses customers, products, orders and line items.

Model each entity as its own table.

📘 Source: [Understand relational data](https://learn.microsoft.com/en-us/training/modules/explore-relational-data-offerings/2-understand-relational-data)

</details>

## 7. `lp2m1-007`

A company moves its database from one system to another. Why do most column datatypes still work?

- **A.** Every system uses exactly the same datatypes
- **B.** Most systems support ANSI standard datatypes
- **C.** Datatypes are stored inside each row
- **D.** Datatypes don't matter in relational tables

<details><summary>✅ Answer</summary>

**B.** Most systems support ANSI standard datatypes

- A: Datatypes vary between systems.
- B: Correct. Datatypes depend on the system, but ANSI standard datatypes are supported by most.
- C: Datatypes are defined per column, not stored per row.
- D: Each column stores data of a specific datatype.

ANSI standard datatypes make designs portable.

📘 Source: [Understand relational data](https://learn.microsoft.com/en-us/training/modules/explore-relational-data-offerings/2-understand-relational-data)

</details>

## 8. `lp2m1-008`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| A Quantity column might be constrained to integer values. | ☐ |
| An Email column is typically defined as a date/time column. | ☐ |
| Text columns can't be variable in length. | ☐ |

<details><summary>💡 Hint</summary>

Match each column to the kind of value it holds. Text lengths can vary.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| A Quantity column might be constrained to integer values. | Yes | Learn gives this example. |
| An Email column is typically defined as a date/time column. | No | Email is character-based (text) data. |
| Text columns can't be variable in length. | No | Text columns can be fixed or variable in length. |

Pick datatypes that match the data.

📘 Source: [Understand relational data](https://learn.microsoft.com/en-us/training/modules/explore-relational-data-offerings/2-understand-relational-data)

</details>

## 9. `lp2m1-009`

A line-items table records which products were in each order. What does one row in it represent?

- **A.** One product's full price history
- **B.** One customer and their address
- **C.** All of the orders placed in a day
- **D.** One product in one order

<details><summary>✅ Answer</summary>

**D.** One product in one order

- A: Price history isn't what a line item row represents.
- B: Customers are in the customer table.
- C: A day's orders would be many rows.
- D: Correct. Learn: each row in the line item table represents a product included in an order.

Line item row = one product in one order.

📘 Source: [Understand relational data](https://learn.microsoft.com/en-us/training/modules/explore-relational-data-offerings/2-understand-relational-data)

</details>

## 10. `lp2m1-010`

A reviewer checks a Product table design. Which TWO statements fit Learn's description of relational tables? (Select two.)

- **A.** Columns hold one instance of the entity each
- **B.** Each column stores data of a specific datatype
- **C.** Each row can choose its own set of columns
- **D.** Some columns can be NULL for some rows

<details><summary>💡 Hint</summary>

One statement is about what a field accepts; the other is about missing values.

</details>

<details><summary>✅ Answer</summary>

**B.** Each column stores data of a specific datatype  
**D.** Some columns can be NULL for some rows

- A: Rows hold instances; columns hold attributes.
- B: Correct. Each column has a specific datatype.
- C: Every row has the same columns.
- D: Correct. Not all columns need a value in every row.

Same columns, typed values, NULL allowed where values are missing.

📘 Source: [Understand relational data](https://learn.microsoft.com/en-us/training/modules/explore-relational-data-offerings/2-understand-relational-data)

</details>

## 11. `lp2m1-011`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| In the relational model, each kind of entity is typically stored in its own table. | ☐ |
| Relational datatypes are identical in every database system. | ☐ |
| A table of orders could include an OrderDate column of date/time type. | ☐ |
| Rows in a relational table are a format for unstructured data. | ☐ |

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| In the relational model, each kind of entity is typically stored in its own table. | Yes | Tables model collections of entities. |
| Relational datatypes are identical in every database system. | No | They depend on the system; ANSI standard types are widely supported. |
| A table of orders could include an OrderDate column of date/time type. | Yes | Learn gives this example. |
| Rows in a relational table are a format for unstructured data. | No | Relational tables are a format for structured data. |

One entity per table; typed columns; structured data.

📘 Source: [Understand relational data](https://learn.microsoft.com/en-us/training/modules/explore-relational-data-offerings/2-understand-relational-data)

</details>

## 12. `lp2m1-012`

A sales spreadsheet repeats each customer's name and address on every row. Which schema design process removes this duplication?

- **A.** Indexing
- **B.** Denormalization
- **C.** Normalization
- **D.** Encryption

<details><summary>✅ Answer</summary>

**C.** Normalization

- A: Indexing speeds up searches.
- B: Denormalization adds duplication.
- C: Correct. Normalization minimizes data duplication and enforces integrity.
- D: Encryption protects data; it doesn't remove duplication.

Remove duplication, enforce integrity → normalization.

📘 Source: [Understand normalization](https://learn.microsoft.com/en-us/training/modules/explore-relational-data-offerings/3-normalization)

</details>

## 13. `lp2m1-013`

Each customer row needs a value that uniquely identifies it. What is this column called?

- **A.** NULL column
- **B.** Primary key
- **C.** Composite index
- **D.** Foreign key

<details><summary>💡 Hint</summary>

It must be unique for every row in its own table.

</details>

<details><summary>✅ Answer</summary>

**B.** Primary key

- A: A NULL column has no value.
- B: Correct. A primary key uniquely identifies each entity instance.
- C: Composite index isn't the term for this.
- D: A foreign key references another table's primary key.

Unique row identifier → primary key.

📘 Source: [Understand normalization](https://learn.microsoft.com/en-us/training/modules/explore-relational-data-offerings/3-normalization)

</details>

## 14. `lp2m1-014`

An Order table stores the ID of the customer who placed each order. What is that column in the Order table?

- **A.** A stored procedure
- **B.** A view
- **C.** A foreign key
- **D.** A primary key of Order

<details><summary>💡 Hint</summary>

The column points to a row in a different table.

</details>

<details><summary>✅ Answer</summary>

**C.** A foreign key

- A: A stored procedure is saved SQL code.
- B: A view is a virtual table.
- C: Correct. The related entity's primary key stored in another table is a foreign key.
- D: The Order table has its own primary key, such as OrderNo.

Referencing another table's key → foreign key.

📘 Source: [Understand normalization](https://learn.microsoft.com/en-us/training/modules/explore-relational-data-offerings/3-normalization)

</details>

## 15. `lp2m1-015`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Normalization separates each entity into its own table. | ☐ |
| After normalization, a customer's address is stored on every order row. | ☐ |
| Normalization helps enforce data integrity. | ☐ |

<details><summary>💡 Hint</summary>

After normalization, each fact is stored once and referred to by a key.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Normalization separates each entity into its own table. | Yes | That's one of Learn's practical rules. |
| After normalization, a customer's address is stored on every order row. | No | It's stored once, in the customer table. |
| Normalization helps enforce data integrity. | Yes | Learn says so. |

Own tables, store once, integrity.

📘 Source: [Understand normalization](https://learn.microsoft.com/en-us/training/modules/explore-relational-data-offerings/3-normalization)

</details>

## 16. `lp2m1-016`

A spreadsheet stores 'Jane Smith, 42 Oak St Seattle' in one cell. What does normalization do with the name and address?

- **A.** Keeps them together to save disk space
- **B.** Puts each attribute in its own column
- **C.** Deletes the address to remove duplicates
- **D.** Moves both values into a new index

<details><summary>💡 Hint</summary>

Two facts share one cell. Normalization splits values into their smallest useful parts.

</details>

<details><summary>✅ Answer</summary>

**B.** Puts each attribute in its own column

- A: Combined cells are what normalization fixes.
- B: Correct. Each discrete attribute goes into its own column.
- C: The address is still needed, just in its own column.
- D: Indexes don't store attributes this way.

One attribute per column.

📘 Source: [Understand normalization](https://learn.microsoft.com/en-us/training/modules/explore-relational-data-offerings/3-normalization)

</details>

## 17. `lp2m1-017`

A customer moves house. In a normalized database, how many rows must change to update their address?

- **A.** Every row in every table
- **B.** No rows; addresses can't change
- **C.** One row in the customer table
- **D.** Every order row for that customer

<details><summary>✅ Answer</summary>

**C.** One row in the customer table

- A: Only the customer row holds the address.
- B: Addresses can be updated.
- C: Correct. Each customer is stored once, so you change one row.
- D: That's the duplication problem normalization removes.

Stored once → updated once.

📘 Source: [Understand normalization](https://learn.microsoft.com/en-us/training/modules/explore-relational-data-offerings/3-normalization)

</details>

## 18. `lp2m1-018`

Someone tries to insert an order for customer ID 999, but no customer 999 exists. The database rejects it. What enforced this?

- **A.** Referential integrity
- **B.** Denormalization rules
- **C.** A composite index scan
- **D.** A view on the tables

<details><summary>💡 Hint</summary>

The rule makes sure that a reference always points to something that exists.

</details>

<details><summary>✅ Answer</summary>

**A.** Referential integrity

- A: Correct. Referential integrity ensures a foreign key value has a matching primary key.
- B: Denormalization adds duplication.
- C: An index speeds searches; it isn't how this rule is described.
- D: Views don't enforce relationships.

No orders for nonexistent customers → referential integrity.

📘 Source: [Understand normalization](https://learn.microsoft.com/en-us/training/modules/explore-relational-data-offerings/3-normalization)

</details>

## 19. `lp2m1-019`

A LineItem table identifies each row by the combination of OrderNo and ItemNo. What kind of key is this?

- **A.** An alias key
- **B.** A composite key
- **C.** A NULL key
- **D.** A foreign key by itself

<details><summary>💡 Hint</summary>

Two columns are needed together to identify the row.

</details>

<details><summary>✅ Answer</summary>

**B.** A composite key

- A: 'Alias key' isn't a relational term.
- B: Correct. A composite key is based on a unique combination of multiple columns.
- C: There's no 'NULL key'.
- D: OrderNo may also be a foreign key, but the combined identifier is a composite key.

Multiple columns together → composite key.

📘 Source: [Understand normalization](https://learn.microsoft.com/en-us/training/modules/explore-relational-data-offerings/3-normalization)

</details>

## 20. `lp2m1-020`

Match each normalization term to its meaning.

Choices: **Primary key** · **Foreign key** · **Composite key** · **Referential integrity**

- Uniquely identifies each row in its table
- Stores the key of a related row in another table
- A key made from a combination of several columns
- A rule that foreign keys must match existing primary keys

<details><summary>💡 Hint</summary>

Identifies a row, points to another table, uses several columns, or keeps references valid?

</details>

<details><summary>✅ Answer</summary>

- Uniquely identifies each row in its table → **Primary key**. That's a primary key.
- Stores the key of a related row in another table → **Foreign key**. That's a foreign key.
- A key made from a combination of several columns → **Composite key**. That's a composite key.
- A rule that foreign keys must match existing primary keys → **Referential integrity**. That's referential integrity.

Keys identify and link; integrity keeps links valid.

📘 Source: [Understand normalization](https://learn.microsoft.com/en-us/training/modules/explore-relational-data-offerings/3-normalization)

</details>

## 21. `lp2m1-021`

Put Learn's practical normalization steps in a sensible order.

- Separate each discrete attribute into its own column
- Separate each entity into its own table
- Uniquely identify each row with a primary key
- Use foreign key columns to link related entities

<details><summary>✅ Answer</summary>

1. Separate each entity into its own table
2. Separate each discrete attribute into its own column
3. Uniquely identify each row with a primary key
4. Use foreign key columns to link related entities

Entities → attributes → primary keys → foreign keys.

📘 Source: [Understand normalization](https://learn.microsoft.com/en-us/training/modules/explore-relational-data-offerings/3-normalization)

</details>

## 22. `lp2m1-022`

A team normalizes a sales spreadsheet into Customer, Product, Order and LineItem tables. Which TWO benefits does Learn describe? (Select two.)

- **A.** Each value can be constrained to an appropriate data type
- **B.** Every query becomes faster with no trade-offs
- **C.** Customers can be filtered easily by city
- **D.** Customer details are copied into each order for speed

<details><summary>💡 Hint</summary>

Splitting the sheet means each column holds one kind of value. What becomes easier to check and to search?

</details>

<details><summary>✅ Answer</summary>

**A.** Each value can be constrained to an appropriate data type  
**C.** Customers can be filtered easily by city

- A: Correct. Separate columns let prices be decimals and quantities integers.
- B: Learn doesn't claim every query gets faster.
- C: Correct. Separate columns give granularity, such as filtering by city.
- D: Copying details is the duplication normalization removes.

Proper datatypes and query granularity.

📘 Source: [Understand normalization](https://learn.microsoft.com/en-us/training/modules/explore-relational-data-offerings/3-normalization)

</details>

## 23. `lp2m1-023`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| A key can be defined as a composite key based on several columns. | ☐ |
| A foreign key value can point to a primary key that doesn't exist, if referential integrity is enforced. | ☐ |
| In an un-normalized spreadsheet, product details may be duplicated for each item sold. | ☐ |
| Normalization increases data duplication to improve integrity. | ☐ |

<details><summary>💡 Hint</summary>

Normalization reduces duplication. Enforced references can't point to nothing.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| A key can be defined as a composite key based on several columns. | Yes | Learn says so. |
| A foreign key value can point to a primary key that doesn't exist, if referential integrity is enforced. | No | Referential integrity prevents that. |
| In an un-normalized spreadsheet, product details may be duplicated for each item sold. | Yes | That's Learn's example. |
| Normalization increases data duplication to improve integrity. | No | Normalization minimizes duplication. |

Composite keys; integrity blocks orphan references; normalization reduces duplication.

📘 Source: [Understand normalization](https://learn.microsoft.com/en-us/training/modules/explore-relational-data-offerings/3-normalization)

</details>

## 24. `lp2m1-024`

An analyst wants to find the address for each order. In the normalized design, how is it found?

- **A.** Use the order's composite key as the address
- **B.** Search every row of every table for it
- **C.** Read the address stored on each order row
- **D.** Follow the foreign key to the customer row

<details><summary>✅ Answer</summary>

**D.** Follow the foreign key to the customer row

- A: Keys identify rows; they aren't addresses.
- B: Keys avoid scanning everything.
- C: In the normalized design the address isn't on the order row.
- D: Correct. The customer's address is stored once and looked up through the foreign key.

Orders → foreign key → customer row → address.

📘 Source: [Understand normalization](https://learn.microsoft.com/en-us/training/modules/explore-relational-data-offerings/3-normalization)

</details>

## 25. `lp2m1-025`

A sales spreadsheet is normalized. Match each problem to how normalization fixes it.

Choices: **Store each customer once** · **Separate columns for name and address** · **Use a foreign key** · **Composite key**

- Customer details repeated on every row
- Name and address combined in one cell
- Orders need to know which customer placed them
- Line items need a unique ID made of OrderNo + ItemNo

<details><summary>💡 Hint</summary>

Duplicate details, combined values, missing links, or a row that needs two columns to identify it?

</details>

<details><summary>✅ Answer</summary>

- Customer details repeated on every row → **Store each customer once**. Each entity instance is stored once.
- Name and address combined in one cell → **Separate columns for name and address**. Each discrete attribute gets its own column.
- Orders need to know which customer placed them → **Use a foreign key**. Store the customer's primary key as a foreign key.
- Line items need a unique ID made of OrderNo + ItemNo → **Composite key**. A composite key uses several columns.

Normalization tackles duplication, combined values and linking.

📘 Source: [Understand normalization](https://learn.microsoft.com/en-us/training/modules/explore-relational-data-offerings/3-normalization)

</details>

## 26. `lp2m1-026`

A DBA lets user1 read and insert data in the Product table with GRANT SELECT, INSERT ON Product TO user1. Which group is GRANT in?

- **A.** Data Manipulation Language (DML)
- **B.** Data Definition Language (DDL)
- **C.** Data Control Language (DCL)
- **D.** Transaction Control Language

<details><summary>💡 Hint</summary>

GRANT decides who can do what. Which group is about permissions?

</details>

<details><summary>✅ Answer</summary>

**C.** Data Control Language (DCL)

- A: DML works with rows.
- B: DDL creates and changes objects.
- C: Correct. GRANT, DENY and REVOKE are DCL statements.
- D: Learn groups SQL into DDL, DCL and DML.

Permissions → DCL.

📘 Source: [Explore SQL](https://learn.microsoft.com/en-us/training/modules/explore-relational-data-offerings/4-query-with-sql)

</details>

## 27. `lp2m1-027`

A developer creates a new Product table. Which statement group does CREATE belong to?

- **A.** DML
- **B.** PL/SQL
- **C.** DCL
- **D.** DDL

<details><summary>💡 Hint</summary>

CREATE changes the structure of the database, not the rows in it.

</details>

<details><summary>✅ Answer</summary>

**D.** DDL

- A: DML manipulates rows.
- B: PL/SQL is Oracle's dialect, not a statement group.
- C: DCL manages permissions.
- D: Correct. CREATE, ALTER, DROP and RENAME are DDL.

Creating objects → DDL.

📘 Source: [Explore SQL](https://learn.microsoft.com/en-us/training/modules/explore-relational-data-offerings/4-query-with-sql)

</details>

## 28. `lp2m1-028`

Which SQL dialect does Azure SQL Database use?

- **A.** PL/pgSQL
- **B.** Transact-SQL (T-SQL)
- **C.** Gremlin graph queries
- **D.** PL/SQL (Procedural SQL)

<details><summary>✅ Answer</summary>

**B.** Transact-SQL (T-SQL)

- A: PL/pgSQL is PostgreSQL's dialect.
- B: Correct. T-SQL is used by SQL Server and Azure SQL services.
- C: Gremlin is a graph query language.
- D: PL/SQL is Oracle's dialect.

SQL Server family → T-SQL.

📘 Source: [Explore SQL](https://learn.microsoft.com/en-us/training/modules/explore-relational-data-offerings/4-query-with-sql)

</details>

## 29. `lp2m1-029`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| SELECT, INSERT, UPDATE and DELETE are DML statements. | ☐ |
| DROP removes rows but keeps the table. | ☐ |
| SQL isn't standardized by ANSI or ISO. | ☐ |

<details><summary>💡 Hint</summary>

DROP removes the object itself. SQL is an agreed standard.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| SELECT, INSERT, UPDATE and DELETE are DML statements. | Yes | They manipulate rows. |
| DROP removes rows but keeps the table. | No | DROP removes the whole object; DELETE removes rows. |
| SQL isn't standardized by ANSI or ISO. | No | SQL was standardized by ANSI (1986) and ISO (1987). |

DML manipulates rows; DROP removes objects.

📘 Source: [Explore SQL](https://learn.microsoft.com/en-us/training/modules/explore-relational-data-offerings/4-query-with-sql)

</details>

## 30. `lp2m1-030`

A table needs a new column for discount codes. Which statement modifies the table's structure?

- **A.** UPDATE
- **B.** ALTER
- **C.** GRANT
- **D.** INSERT

<details><summary>💡 Hint</summary>

You need to change the structure of a table that exists, not the data in its rows.

</details>

<details><summary>✅ Answer</summary>

**B.** ALTER

- A: UPDATE changes data in existing rows.
- B: Correct. ALTER modifies an object's structure, such as adding a column.
- C: GRANT gives permissions.
- D: INSERT adds rows.

Change structure → ALTER (DDL).

📘 Source: [Explore SQL](https://learn.microsoft.com/en-us/training/modules/explore-relational-data-offerings/4-query-with-sql)

</details>

## 31. `lp2m1-031`

A contractor's earlier permission to update the Product table must be taken away. Which statement removes a previously granted permission?

- **A.** DELETE
- **B.** REVOKE
- **C.** DENY
- **D.** DROP

<details><summary>✅ Answer</summary>

**B.** REVOKE

- A: DELETE removes rows.
- B: Correct. REVOKE removes a previously granted permission.
- C: DENY explicitly denies permission; Learn lists REVOKE for removing a grant.
- D: DROP removes an object.

Take back a grant → REVOKE.

📘 Source: [Explore SQL](https://learn.microsoft.com/en-us/training/modules/explore-relational-data-offerings/4-query-with-sql)

</details>

## 32. `lp2m1-032`

Match each SQL statement to its group.

Choices: **DDL** · **DCL** · **DML**

- RENAME
- DENY
- INSERT
- DROP
- SELECT

<details><summary>💡 Hint</summary>

Objects, permissions or rows? Sort the statements by what they act on.

</details>

<details><summary>✅ Answer</summary>

- RENAME → **DDL**. RENAME changes an object, so it's DDL.
- DENY → **DCL**. DENY manages permissions: DCL.
- INSERT → **DML**. INSERT adds rows: DML.
- DROP → **DDL**. DROP removes an object: DDL.
- SELECT → **DML**. SELECT reads rows: DML.

DDL = objects; DCL = permissions; DML = rows.

📘 Source: [Explore SQL](https://learn.microsoft.com/en-us/training/modules/explore-relational-data-offerings/4-query-with-sql)

</details>

## 33. `lp2m1-033`

A column is defined as Name VARCHAR(20) NOT NULL. What does NOT NULL mean?

- **A.** The column is mandatory
- **B.** The column can store any kind of datatype
- **C.** The column has to stay empty
- **D.** The column is the table's primary key

<details><summary>💡 Hint</summary>

NULL means "no value". What does the rule say about leaving it empty?

</details>

<details><summary>✅ Answer</summary>

**A.** The column is mandatory

- A: Correct. NOT NULL columns are mandatory columns.
- B: VARCHAR(20) fixes the datatype.
- C: That would be the opposite.
- D: PRIMARY KEY is a separate clause.

NOT NULL = mandatory.

📘 Source: [Explore SQL](https://learn.microsoft.com/en-us/training/modules/explore-relational-data-offerings/4-query-with-sql)

</details>

## 34. `lp2m1-034`

A team moves from Oracle to Azure SQL. Which TWO statements about SQL dialects are correct? (Select two.)

- **A.** Azure SQL uses Transact-SQL
- **B.** All vendors use identical SQL
- **C.** Oracle uses PL/SQL
- **D.** PostgreSQL uses Transact-SQL

<details><summary>💡 Hint</summary>

Microsoft's dialect has "Transact" in its name. Oracle has its own.

</details>

<details><summary>✅ Answer</summary>

**A.** Azure SQL uses Transact-SQL  
**C.** Oracle uses PL/SQL

- A: Correct. Azure SQL services use T-SQL.
- B: Vendors add proprietary extensions, creating dialects.
- C: Correct. PL/SQL is Oracle's dialect.
- D: PostgreSQL uses PL/pgSQL.

Oracle PL/SQL; SQL Server/Azure SQL T-SQL; PostgreSQL PL/pgSQL.

📘 Source: [Explore SQL](https://learn.microsoft.com/en-us/training/modules/explore-relational-data-offerings/4-query-with-sql)

</details>

## 35. `lp2m1-035`

An admin runs DROP TABLE Orders by mistake and has no backup. What happens?

- **A.** The table is moved to a database recycle bin
- **B.** The table and its rows are gone for good
- **C.** The rows are removed, but the table remains
- **D.** Nothing happens until a COMMIT is typed

<details><summary>💡 Hint</summary>

DROP isn't the same as deleting rows. What does it remove?

</details>

<details><summary>✅ Answer</summary>

**B.** The table and its rows are gone for good

- A: Learn describes no recycle bin.
- B: Correct. DROP permanently removes the object; without a backup you can't retrieve the data.
- C: That describes DELETE without a WHERE clause.
- D: Learn warns DROP permanently removes the object.

DROP removes the object and its rows permanently.

📘 Source: [Explore SQL](https://learn.microsoft.com/en-us/training/modules/explore-relational-data-offerings/4-query-with-sql)

</details>

## 36. `lp2m1-036`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| SQL enforces that every table has a primary key. | ☐ |
| T-SQL includes extensions for writing stored procedures and triggers. | ☐ |
| Proprietary vendor extensions have resulted in different SQL dialects. | ☐ |
| Copilot in Azure can't help with T-SQL for Azure SQL Database. | ☐ |

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| SQL enforces that every table has a primary key. | No | Each table should have one, but SQL doesn't enforce it. |
| T-SQL includes extensions for writing stored procedures and triggers. | Yes | Learn says so. |
| Proprietary vendor extensions have resulted in different SQL dialects. | Yes | Learn says so. |
| Copilot in Azure can't help with T-SQL for Azure SQL Database. | No | Learn: Copilot in Azure can generate T-SQL queries from natural language. |

Primary keys aren't enforced by SQL; T-SQL extensions; dialects; Copilot.

📘 Source: [Explore SQL](https://learn.microsoft.com/en-us/training/modules/explore-relational-data-offerings/4-query-with-sql)

</details>

## 37. `lp2m1-037`

Match each task to the statement that does it.

Choices: **CREATE** · **GRANT** · **UPDATE** · **DELETE**

- Build a new view for delivery addresses
- Let the reporting group read the Sales table
- Change a customer's address
- Remove discontinued products from a table

<details><summary>💡 Hint</summary>

A new object, a permission, a change to existing rows, or removing rows?

</details>

<details><summary>✅ Answer</summary>

- Build a new view for delivery addresses → **CREATE**. CREATE makes new objects such as views.
- Let the reporting group read the Sales table → **GRANT**. GRANT gives permissions.
- Change a customer's address → **UPDATE**. UPDATE modifies existing rows.
- Remove discontinued products from a table → **DELETE**. DELETE removes rows.

Pick the statement by what it acts on: objects, permissions or rows.

📘 Source: [Explore SQL](https://learn.microsoft.com/en-us/training/modules/explore-relational-data-offerings/4-query-with-sql)

</details>

## 38. `lp2m1-038`

A junior says, “DDL and DML are the same, they both change the database.” What's the best correction?

- **A.** DDL reads rows, while DML grants permissions
- **B.** DDL changes objects; DML changes their rows
- **C.** DML deletes tables, while DDL inserts rows
- **D.** DDL is for Oracle, and DML is for SQL Server

<details><summary>✅ Answer</summary>

**B.** DDL changes objects; DML changes their rows

- A: Reading rows is DML; permissions are DCL.
- B: Correct. DDL works on object definitions; DML works on data rows.
- C: It's the other way around: DDL drops tables, DML inserts rows.
- D: Both groups are part of standard SQL.

DDL = structure; DML = data.

📘 Source: [Explore SQL](https://learn.microsoft.com/en-us/training/modules/explore-relational-data-offerings/4-query-with-sql)

</details>

## 39. `lp2m1-039`

A sales rep needs every column for customers who live in Seattle. Which query does this?

- **A.** DELETE FROM Customer WHERE City = 'Seattle';
- **B.** UPDATE Customer SET City = 'Seattle' WHERE ID > 0;
- **C.** SELECT City FROM Customer ORDER BY City;
- **D.** SELECT * FROM Customer WHERE City = 'Seattle';

<details><summary>💡 Hint</summary>

"Every column" and "only Seattle" need one part each in a query that only reads.

</details>

<details><summary>✅ Answer</summary>

**D.** SELECT * FROM Customer WHERE City = 'Seattle';

- A: This deletes the Seattle customers.
- B: This changes customers' cities to Seattle instead of reading data.
- C: This returns only the City column for all customers.
- D: Correct. * selects all columns and WHERE filters to Seattle.

SELECT * … WHERE filters rows and returns all columns.

📘 Source: [Explore SQL](https://learn.microsoft.com/en-us/training/modules/explore-relational-data-offerings/4-query-with-sql)

</details>

## 40. `lp2m1-040`

A report must list Seattle customers sorted by last name. Which clause sorts the results?

- **A.** SORT ROWS LastName
- **B.** WHERE LastName
- **C.** GROUP LastName
- **D.** ORDER BY LastName

<details><summary>💡 Hint</summary>

One clause filters, another sorts. Which one is about sequence?

</details>

<details><summary>✅ Answer</summary>

**D.** ORDER BY LastName

- A: SORT ROWS isn't SQL syntax.
- B: WHERE filters rows.
- C: GROUP isn't the sorting clause in this unit.
- D: Correct. ORDER BY sorts the data by the given column.

Sort → ORDER BY.

📘 Source: [Explore SQL](https://learn.microsoft.com/en-us/training/modules/explore-relational-data-offerings/4-query-with-sql)

</details>

## 41. `lp2m1-041`

A developer adds a new product, ID 99, named 'Drill', priced 4.99. Which statement does this?

- **A.** UPDATE Product SET Name = 'Drill', Price = 4.99 WHERE ID = 99;
- **B.** INSERT INTO Product(ID, Name, Price) VALUES (99, 'Drill', 4.99);
- **C.** SELECT ID, Name, Price FROM Product WHERE ID = 99 ORDER BY Name;
- **D.** CREATE TABLE Product (ID INT, Name VARCHAR(20), Price DECIMAL);

<details><summary>✅ Answer</summary>

**B.** INSERT INTO Product(ID, Name, Price) VALUES (99, 'Drill', 4.99);

- A: UPDATE changes an existing row; it doesn't add a new product.
- B: Correct. INSERT INTO … VALUES adds a new row.
- C: This reads rows; it doesn't add one.
- D: This creates a table, not a row.

Add a row → INSERT.

📘 Source: [Explore SQL](https://learn.microsoft.com/en-us/training/modules/explore-relational-data-offerings/4-query-with-sql)

</details>

## 42. `lp2m1-042`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| A WHERE clause limits which rows a query selects. | ☐ |
| Without ORDER BY, SELECT results come back sorted by the primary key. | ☐ |
| You can list specific column names in the SELECT clause. | ☐ |

<details><summary>💡 Hint</summary>

Without a sort clause, is any sequence guaranteed?

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| A WHERE clause limits which rows a query selects. | Yes | Only rows matching the criteria are selected. |
| Without ORDER BY, SELECT results come back sorted by the primary key. | No | Rows aren't guaranteed in any order without ORDER BY. |
| You can list specific column names in the SELECT clause. | Yes | That returns a subset of columns. |

WHERE filters; ORDER BY sorts; list columns for a subset.

📘 Source: [Explore SQL](https://learn.microsoft.com/en-us/training/modules/explore-relational-data-offerings/4-query-with-sql)

</details>

## 43. `lp2m1-043`

A query must combine order details with each customer's address from another table. Which clause connects the two tables?

- **A.** ORDER BY
- **B.** VALUES
- **C.** WHERE … IN
- **D.** JOIN … ON

<details><summary>✅ Answer</summary>

**D.** JOIN … ON

- A: ORDER BY sorts.
- B: VALUES supplies data for INSERT.
- C: WHERE filters rows.
- D: Correct. JOIN with an ON condition combines rows from two tables.

Combine tables → JOIN.

📘 Source: [Explore SQL](https://learn.microsoft.com/en-us/training/modules/explore-relational-data-offerings/4-query-with-sql)

</details>

## 44. `lp2m1-044`

A developer runs UPDATE Customer SET Address = '123 High St.' and forgets the WHERE clause. What happens?

- **A.** SQL asks for confirmation first
- **B.** Every customer's address is changed
- **C.** Just customer ID 1 is changed
- **D.** Nothing changes until a WHERE is added

<details><summary>💡 Hint</summary>

WHERE limits which rows are affected. What's the limit when it's missing?

</details>

<details><summary>✅ Answer</summary>

**B.** Every customer's address is changed

- A: SQL has no 'are you sure?' prompt.
- B: Correct. Without WHERE, UPDATE modifies every row.
- C: Only a WHERE ID = 1 clause would limit it.
- D: The statement runs as written.

No WHERE = every row.

📘 Source: [Explore SQL](https://learn.microsoft.com/en-us/training/modules/explore-relational-data-offerings/4-query-with-sql)

</details>

## 45. `lp2m1-045`

A JOIN between [Order] AS o and Customer AS c needs a join condition. What does a typical condition match?

- **A.** The datatypes of the joined columns
- **B.** The names of the two tables involved
- **C.** A foreign key to its matching primary key
- **D.** Every column in both of the tables

<details><summary>💡 Hint</summary>

The link between two tables is a value stored in one that identifies a row in the other.

</details>

<details><summary>✅ Answer</summary>

**C.** A foreign key to its matching primary key

- A: Datatypes don't connect rows.
- B: Table names don't connect rows.
- C: Correct. A typical join condition matches a foreign key to its associated primary key.
- D: Matching every column isn't a join condition.

ON o.Customer = c.ID: foreign key = primary key.

📘 Source: [Explore SQL](https://learn.microsoft.com/en-us/training/modules/explore-relational-data-offerings/4-query-with-sql)

</details>

## 46. `lp2m1-046`

Why is the Order table written as [Order] in a T-SQL query?

- **A.** ORDER is a reserved T-SQL keyword
- **B.** Brackets mark the object as a view
- **C.** Every table name in T-SQL needs brackets
- **D.** Brackets make the query run faster

<details><summary>💡 Hint</summary>

Think about another use of that word in SQL, such as sorting.

</details>

<details><summary>✅ Answer</summary>

**A.** ORDER is a reserved T-SQL keyword

- A: Correct. Learn: because ORDER is a reserved keyword, the name is enclosed in square brackets.
- B: Brackets don't mark views.
- C: Only names that clash with keywords need them here.
- D: Brackets don't affect speed.

Reserved word → [Order].

📘 Source: [Explore SQL](https://learn.microsoft.com/en-us/training/modules/explore-relational-data-offerings/4-query-with-sql)

</details>

## 47. `lp2m1-047`

Match each clause to what it does.

Choices: **SELECT** · **FROM** · **WHERE** · **ORDER BY**

- Chooses the columns to return
- Names the table to read
- Keeps only rows that match criteria
- Sorts the result

<details><summary>💡 Hint</summary>

Which columns, which table, which rows, and in what sequence?

</details>

<details><summary>✅ Answer</summary>

- Chooses the columns to return → **SELECT**. SELECT lists the columns.
- Names the table to read → **FROM**. FROM names the table.
- Keeps only rows that match criteria → **WHERE**. WHERE filters rows.
- Sorts the result → **ORDER BY**. ORDER BY sorts.

SELECT columns, FROM table, WHERE rows, ORDER BY sort.

📘 Source: [Explore SQL](https://learn.microsoft.com/en-us/training/modules/explore-relational-data-offerings/4-query-with-sql)

</details>

## 48. `lp2m1-048`

Product 162 is discontinued and must be removed. Which statement removes only that product?

- **A.** DELETE FROM Product WHERE ID = 162;
- **B.** DELETE FROM Product;
- **C.** UPDATE Product SET Name = NULL WHERE ID = 162;
- **D.** DROP TABLE Product WHERE ID = 162;

<details><summary>💡 Hint</summary>

You want to remove one row, not all of them and not the table.

</details>

<details><summary>✅ Answer</summary>

**A.** DELETE FROM Product WHERE ID = 162;

- A: Correct. DELETE with a WHERE clause removes only matching rows.
- B: Without WHERE, every product is deleted.
- C: This blanks the product's name, but the row still exists.
- D: DROP TABLE removes the whole table; it doesn't take a WHERE clause.

Remove specific rows → DELETE … WHERE.

📘 Source: [Explore SQL](https://learn.microsoft.com/en-us/training/modules/explore-relational-data-offerings/4-query-with-sql)

</details>

## 49. `lp2m1-049`

Put the clauses of this query in the order they're written: return name and city of Seattle customers, sorted by last name.

- FROM Customer
- ORDER BY LastName
- SELECT FirstName, LastName, City
- WHERE City = 'Seattle'

<details><summary>✅ Answer</summary>

1. SELECT FirstName, LastName, City
2. FROM Customer
3. WHERE City = 'Seattle'
4. ORDER BY LastName

SELECT … FROM … WHERE … ORDER BY.

📘 Source: [Explore SQL](https://learn.microsoft.com/en-us/training/modules/explore-relational-data-offerings/4-query-with-sql)

</details>

## 50. `lp2m1-050`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| T-SQL lets you insert several rows with multiple value lists in one INSERT. | ☐ |
| DELETE without a WHERE clause removes every row from the table. | ☐ |
| Table aliases such as o and c change the table names permanently. | ☐ |
| SQL prompts 'are you sure?' before an UPDATE without WHERE. | ☐ |

<details><summary>💡 Hint</summary>

Aliases last only for the query. SQL carries out what you write without asking.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| T-SQL lets you insert several rows with multiple value lists in one INSERT. | Yes | Learn says some dialects, including T-SQL, allow this. |
| DELETE without a WHERE clause removes every row from the table. | Yes | Learn warns about this. |
| Table aliases such as o and c change the table names permanently. | No | Aliases just abbreviate names inside the query. |
| SQL prompts 'are you sure?' before an UPDATE without WHERE. | No | SQL doesn't provide confirmation prompts. |

Multi-row INSERT; DELETE without WHERE; aliases are query-only; no prompts.

📘 Source: [Explore SQL](https://learn.microsoft.com/en-us/training/modules/explore-relational-data-offerings/4-query-with-sql)

</details>

## 51. `lp2m1-051`

A team reviews a script before running it on production. Which TWO lines are dangerous because they affect every row? (Select two.)

- **A.** UPDATE Customer SET City = 'Pune';
- **B.** UPDATE Customer SET City = 'Pune' WHERE ID = 7;
- **C.** SELECT * FROM Customer WHERE ID = 1;
- **D.** DELETE FROM Product;

<details><summary>✅ Answer</summary>

**A.** UPDATE Customer SET City = 'Pune';  
**D.** DELETE FROM Product;

- A: Correct. No WHERE clause, so every customer's city changes.
- B: The WHERE clause limits it to one row.
- C: SELECT only reads one row.
- D: Correct. No WHERE clause, so every product is deleted.

UPDATE/DELETE without WHERE hit every row.

📘 Source: [Explore SQL](https://learn.microsoft.com/en-us/training/modules/explore-relational-data-offerings/4-query-with-sql)

</details>

## 52. `lp2m1-052`

An analyst needs OrderNo, OrderDate and the customer's City for every order. Which query fits?

- **A.** UPDATE [Order] SET City = (SELECT City FROM Customer WHERE ID = 1);
- **B.** SELECT o.OrderNo, o.OrderDate, c.City FROM [Order] AS o JOIN Customer AS c ON o.Customer = c.ID;
- **C.** SELECT OrderNo, OrderDate, City FROM [Order] WHERE City IS NOT NULL ORDER BY City;
- **D.** SELECT c.City FROM Customer AS c WHERE c.ID IN (SELECT OrderNo FROM [Order]);

<details><summary>💡 Hint</summary>

The data comes from two tables, so they have to be connected by customer ID.

</details>

<details><summary>✅ Answer</summary>

**B.** SELECT o.OrderNo, o.OrderDate, c.City FROM [Order] AS o JOIN Customer AS c ON o.Customer = c.ID;

- A: UPDATE changes data instead of reading it.
- B: Correct. The JOIN matches each order's customer foreign key to the customer's primary key.
- C: Orders don't store City; you need the JOIN.
- D: This compares customer IDs with order numbers, which aren't related, and returns City alone.

Columns from two tables → JOIN on foreign key = primary key.

📘 Source: [Explore SQL](https://learn.microsoft.com/en-us/training/modules/explore-relational-data-offerings/4-query-with-sql)

</details>

## 53. `lp2m1-053`

A team wants a single object that shows delivery details by combining the Order and Customer tables, and that can be queried like a table. What should they create?

- **A.** A view
- **B.** A primary key
- **C.** An index
- **D.** A trigger

<details><summary>💡 Hint</summary>

It behaves like a table but is really a saved SELECT.

</details>

<details><summary>✅ Answer</summary>

**A.** A view

- A: Correct. A view is a virtual table based on a SELECT query over one or more tables.
- B: A primary key identifies rows.
- C: An index speeds searches; it doesn't combine tables.
- D: A trigger is code that runs automatically when data changes; it isn't a queryable combined object.

Virtual table from a query → view.

📘 Source: [Describe database objects](https://learn.microsoft.com/en-us/training/modules/explore-relational-data-offerings/5-database-objects)

</details>

## 54. `lp2m1-054`

Searches by product name are slow on a table with millions of rows. Which object can speed them up?

- **A.** A DROP statement
- **B.** A NULL column
- **C.** A view on the Product table
- **D.** An index on the Name column

<details><summary>✅ Answer</summary>

**D.** An index on the Name column

- A: DROP removes objects.
- B: NULL columns have no effect on speed.
- C: A view doesn't make searches faster by itself.
- D: Correct. An index on the searched column lets the database find rows without scanning the whole table.

Faster lookups by a column → index.

📘 Source: [Describe database objects](https://learn.microsoft.com/en-us/training/modules/explore-relational-data-offerings/5-database-objects)

</details>

## 55. `lp2m1-055`

Apps often need to rename a product by ID. Which object can encapsulate that logic and run on command with parameters?

- **A.** An index on Product
- **B.** A stored procedure
- **C.** A composite key
- **D.** A view on Product

<details><summary>💡 Hint</summary>

It runs on command and takes parameters. Which object stores logic?

</details>

<details><summary>✅ Answer</summary>

**B.** A stored procedure

- A: Indexes speed searches.
- B: Correct. Stored procedures define SQL statements that run on command, with parameters.
- C: Keys identify rows.
- D: Views return data from a SELECT.

Reusable logic with parameters → stored procedure.

📘 Source: [Describe database objects](https://learn.microsoft.com/en-us/training/modules/explore-relational-data-offerings/5-database-objects)

</details>

## 56. `lp2m1-056`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| You can query and filter a view in much the same way as a table. | ☐ |
| An index is like the index at the back of a book. | ☐ |
| A stored procedure runs once and is then deleted. | ☐ |

<details><summary>💡 Hint</summary>

A saved procedure can be used many times.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| You can query and filter a view in much the same way as a table. | Yes | Learn says so. |
| An index is like the index at the back of a book. | Yes | Learn uses this analogy. |
| A stored procedure runs once and is then deleted. | No | It runs on command, as often as needed. |

Views query like tables; indexes like a book index; procedures run on demand.

📘 Source: [Describe database objects](https://learn.microsoft.com/en-us/training/modules/explore-relational-data-offerings/5-database-objects)

</details>

## 57. `lp2m1-057`

How do you run the stored procedure RenameProduct to rename product 201 to 'Spanner'?

- **A.** CREATE VIEW RenameProduct;
- **B.** EXEC RenameProduct 201, 'Spanner';
- **C.** INSERT RenameProduct VALUES (201);
- **D.** SELECT RenameProduct(201);

<details><summary>✅ Answer</summary>

**B.** EXEC RenameProduct 201, 'Spanner';

- A: CREATE VIEW makes a view.
- B: Correct. EXEC runs the procedure, passing the parameters.
- C: INSERT adds rows to a table.
- D: SELECT doesn't run a procedure this way.

Run a procedure → EXEC with parameters.

📘 Source: [Describe database objects](https://learn.microsoft.com/en-us/training/modules/explore-relational-data-offerings/5-database-objects)

</details>

## 58. `lp2m1-058`

What does an index contain, according to Learn?

- **A.** A list of user permissions for the table
- **B.** A full backup copy of the whole table
- **C.** A saved SELECT query over the table
- **D.** A sorted copy of a column, with row pointers

<details><summary>💡 Hint</summary>

Think of the index in a book: the terms are in order, and each one tells you where to look.

</details>

<details><summary>✅ Answer</summary>

**D.** A sorted copy of a column, with row pointers

- A: Permissions are managed with DCL.
- B: Indexes aren't backups.
- C: A saved SELECT is a view.
- D: Correct. An index holds a sorted copy of the column with pointers to the rows.

Index = sorted copy + pointers.

📘 Source: [Describe database objects](https://learn.microsoft.com/en-us/training/modules/explore-relational-data-offerings/5-database-objects)

</details>

## 59. `lp2m1-059`

Match each object to its description.

Choices: **View** · **Stored procedure** · **Index**

- A virtual table based on a SELECT query
- SQL statements run on command, with parameters
- A tree-based structure that helps find rows quickly

<details><summary>✅ Answer</summary>

- A virtual table based on a SELECT query → **View**. That's a view.
- SQL statements run on command, with parameters → **Stored procedure**. That's a stored procedure.
- A tree-based structure that helps find rows quickly → **Index**. That's an index.

View = virtual table; procedure = saved logic; index = fast lookup.

📘 Source: [Describe database objects](https://learn.microsoft.com/en-us/training/modules/explore-relational-data-offerings/5-database-objects)

</details>

## 60. `lp2m1-060`

A table has only 20 rows and an index on Name. The query optimizer reads the whole table instead of using the index. Why?

- **A.** The index was deleted automatically
- **B.** Indexes work on views, not tables
- **C.** Small tables can't have any indexes
- **D.** With few rows, the index isn't faster

<details><summary>💡 Hint</summary>

Reading 20 rows takes almost no time. When is a shortcut worth using?

</details>

<details><summary>✅ Answer</summary>

**D.** With few rows, the index isn't faster

- A: Nothing deletes the index.
- B: Indexes work on tables.
- C: Small tables can have indexes; they just may not help.
- D: Correct. Learn: for a table with few rows, the optimizer may ignore the index.

Indexes help most on large tables.

📘 Source: [Describe database objects](https://learn.microsoft.com/en-us/training/modules/explore-relational-data-offerings/5-database-objects)

</details>

## 61. `lp2m1-061`

A DBA explains the cost of adding many indexes. Which TWO points does Learn make? (Select two.)

- **A.** Indexes make every query slower
- **B.** Indexes stop users from reading data
- **C.** Writes must maintain every index
- **D.** Each index consumes storage space

<details><summary>💡 Hint</summary>

It is an extra structure, and it has to be kept up to date. What are the two costs of that?

</details>

<details><summary>✅ Answer</summary>

**C.** Writes must maintain every index  
**D.** Each index consumes storage space

- A: Indexes usually speed up queries on large tables.
- B: Indexes don't block reading.
- C: Correct. Every write must maintain the indexes, which can slow writes.
- D: Correct. Indexes aren't free; they use storage.

Indexes: faster reads, more storage, slower writes.

📘 Source: [Describe database objects](https://learn.microsoft.com/en-us/training/modules/explore-relational-data-offerings/5-database-objects)

</details>

## 62. `lp2m1-062`

An order-entry table gets thousands of inserts a second. Someone proposes an index on every column 'to make everything fast'. What's the main risk?

- **A.** The table can't have more than one index
- **B.** Reads on the table become impossible
- **C.** Indexes start deleting the oldest rows
- **D.** Writes slow down as indexes are maintained

<details><summary>✅ Answer</summary>

**D.** Writes slow down as indexes are maintained

- A: You can create many indexes on a table.
- B: Indexes don't stop reads.
- C: Indexes don't delete data.
- D: Correct. Each insert, update and delete must maintain every index, slowing writes.

Balance query speed against write cost.

📘 Source: [Describe database objects](https://learn.microsoft.com/en-us/training/modules/explore-relational-data-offerings/5-database-objects)

</details>

## 63. `lp2m1-063`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| A view can be based on rows from more than one table. | ☐ |
| An index stores an unsorted copy of the whole table. | ☐ |
| Indexes speed up insert operations on a table. | ☐ |
| A stored procedure can take parameters such as a product ID. | ☐ |

<details><summary>💡 Hint</summary>

An index is kept in order, and it has to be updated when rows are added.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| A view can be based on rows from more than one table. | Yes | A view is a window on rows in one or more tables. |
| An index stores an unsorted copy of the whole table. | No | An index stores a sorted copy of the indexed column, with pointers to the rows. |
| Indexes speed up insert operations on a table. | No | Maintaining indexes can slow inserts, updates and deletes. |
| A stored procedure can take parameters such as a product ID. | Yes | Learn's example uses @ProductID and @NewName. |

Views over many tables; indexes speed reads, slow writes; procedures take parameters.

📘 Source: [Describe database objects](https://learn.microsoft.com/en-us/training/modules/explore-relational-data-offerings/5-database-objects)

</details>

## 64. `lp2m1-064`

Match each requirement to the object that meets it.

Choices: **View** · **Stored procedure** · **Index**

- Give analysts one simple object for 'order + delivery address'
- Run the same price-change logic for any product ID
- Speed up WHERE Name = '…' searches on a huge table
- Find products quickly by Price as well

<details><summary>💡 Hint</summary>

Simplify a query, run logic with parameters, or find rows faster?

</details>

<details><summary>✅ Answer</summary>

- Give analysts one simple object for 'order + delivery address' → **View**. A view combines tables into one queryable object.
- Run the same price-change logic for any product ID → **Stored procedure**. A stored procedure with parameters.
- Speed up WHERE Name = '…' searches on a huge table → **Index**. An index on Name.
- Find products quickly by Price as well → **Index**. Another index on Price.

View for convenience, procedure for logic, index for speed.

📘 Source: [Describe database objects](https://learn.microsoft.com/en-us/training/modules/explore-relational-data-offerings/5-database-objects)

</details>

## 65. `lp2m1-065`

A developer creates CREATE VIEW Deliveries AS SELECT … FROM [Order] JOIN Customer …, then runs SELECT … FROM Deliveries WHERE City = 'Seattle'. What happens?

- **A.** The Customer table is deleted
- **B.** The view's query runs and is filtered to Seattle
- **C.** A new physical table of all deliveries is created
- **D.** The WHERE clause is ignored for views

<details><summary>💡 Hint</summary>

A view holds no data of its own. What happens behind the scenes when you select from it?

</details>

<details><summary>✅ Answer</summary>

**B.** The view's query runs and is filtered to Seattle

- A: Views don't delete tables.
- B: Correct. A view is a virtual table; you query and filter it like a table.
- C: A view is virtual, not a separate physical table.
- D: You can filter a view with WHERE.

Query a view like a table.

📘 Source: [Describe database objects](https://learn.microsoft.com/en-us/training/modules/explore-relational-data-offerings/5-database-objects)

</details>

---

Part of **DP-900 Prep**, a free course by Aryan Tripathi · [aryantripathi.dev/dp-900](https://aryantripathi.dev/dp-900) · Practice questions written from the public Microsoft Learn course DP-900T00. Not real exam questions. Not affiliated with Microsoft.
