# Practice: LP1 · M1 Explore core data concepts

> 85 questions · try each one before opening the hint, then the answer · [lesson](../content/lessons/lp1m1.md) · [interactive version](https://aryantripathi.dev/dp-900/lp-1/explore-core-data-concepts)

## 1. `lp1m1-001`

A company stores customer records in a table where every row has the same columns: CustomerID, Name, Email and Phone. What kind of data is this?

- **A.** Structured data
- **B.** Unstructured data
- **C.** Semi-structured data
- **D.** Vector data

<details><summary>💡 Hint</summary>

Every row has exactly the same columns. Is the schema fixed or flexible?

</details>

<details><summary>✅ Answer</summary>

**A.** Structured data

- A: Correct. Structured data adheres to a fixed schema; tabular rows and columns are the most common form.
- B: Unstructured data has no specific structure, like images or audio.
- C: Semi-structured data allows fields to vary between records. Here every row has the same columns.
- D: Vector data is a numerical representation of content used by AI.

Fixed schema + rows and columns = structured data.

📘 Source: [Identify data formats](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/2-data-formats)

</details>

## 2. `lp1m1-002`

A support team keeps recordings of phone calls and photos of damaged products. What kind of data is this?

- **A.** Semi-structured data
- **B.** Structured data
- **C.** Unstructured data
- **D.** Relational data

<details><summary>💡 Hint</summary>

Recordings and photos have no fields or columns you could query.

</details>

<details><summary>✅ Answer</summary>

**C.** Unstructured data

- A: Semi-structured data has some structure, like JSON fields.
- B: Structured data follows a fixed tabular schema.
- C: Correct. Audio, images, video and documents are examples of unstructured data.
- D: Relational data is structured data in related tables.

Documents, images, audio, video and binary files are unstructured.

📘 Source: [Identify data formats](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/2-data-formats)

</details>

## 3. `lp1m1-003`

Most customers in an app have one email address, some have several, and some have none. The data is stored as JSON documents. What kind of data is this?

- **A.** Semi-structured data
- **B.** Unstructured data
- **C.** Fixed-width text data
- **D.** Structured relational data

<details><summary>💡 Hint</summary>

There is some structure, but the fields vary from one customer to the next.

</details>

<details><summary>✅ Answer</summary>

**A.** Semi-structured data

- A: Correct. Learn uses this exact example: some structure, but variation between entity instances.
- B: The data has structure (fields), so it isn't unstructured.
- C: Fixed-width is a text file layout, not a data category.
- D: Structured data needs the same fields for every record.

Some structure, with variation between records → semi-structured.

📘 Source: [Identify data formats](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/2-data-formats)

</details>

## 4. `lp1m1-004`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Structured data adheres to a fixed schema. | ☐ |
| Semi-structured data can't be represented in JSON. | ☐ |
| An attribute is a characteristic of an entity, such as a customer's address. | ☐ |

<details><summary>💡 Hint</summary>

JSON is the classic example of data with a flexible structure. An attribute describes an entity.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Structured data adheres to a fixed schema. | Yes | That's Learn's definition. |
| Semi-structured data can't be represented in JSON. | No | Learn says JSON is just one of many ways. |
| An attribute is a characteristic of an entity, such as a customer's address. | Yes | Entities have one or more attributes. |

Fixed schema, flexible JSON, entities and attributes.

📘 Source: [Identify data formats](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/2-data-formats)

</details>

## 5. `lp1m1-005`

A developer stores customers and products in database tables that reference one another by key values. Which model does Learn say this is?

- **A.** A relational model with keys
- **B.** A shared network file store
- **C.** A vector index for search
- **D.** A graph model of linked nodes

<details><summary>💡 Hint</summary>

Tables that refer to each other by matching values: which classic model works like that?

</details>

<details><summary>✅ Answer</summary>

**A.** A relational model with keys

- A: Correct. Structured data is often stored in tables that reference one another with keys in a relational model.
- B: A file store holds files rather than related tables.
- C: Vector indexes support similarity search for AI.
- D: Graph databases store nodes and relationships, not tables with keys.

Tables linked by key values → relational model.

📘 Source: [Identify data formats](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/2-data-formats)

</details>

## 6. `lp1m1-006`

An AI search app needs to find product descriptions that mean the same thing as a user's question, even with different words. Which kind of data does Learn say supports this?

- **A.** XML documents with tags
- **B.** Vector data (embeddings)
- **C.** Delimited text files (CSV)
- **D.** Fixed-width text records

<details><summary>✅ Answer</summary>

**B.** Vector data (embeddings)

- A: XML is a markup format for structured data.
- B: Correct. Vector data is a numerical representation of content that AI apps use to find semantically similar content.
- C: CSV files store structured rows; they don't capture meaning.
- D: Fixed-width is a text layout.

Semantic similarity in AI apps → vector data (embeddings).

📘 Source: [Identify data formats](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/2-data-formats)

</details>

## 7. `lp1m1-007`

Match each example to its type of data.

Choices: **Structured** · **Semi-structured** · **Unstructured**

- A sales table where every row has OrderID, Date and Amount
- Customer JSON documents where some have a 'unit' field and others don't
- MP4 training videos
- Scanned PDF contracts

<details><summary>✅ Answer</summary>

- A sales table where every row has OrderID, Date and Amount → **Structured**. Same fields for every row: structured.
- Customer JSON documents where some have a 'unit' field and others don't → **Semi-structured**. Fields vary between records: semi-structured.
- MP4 training videos → **Unstructured**. Video has no specific structure: unstructured.
- Scanned PDF contracts → **Unstructured**. Documents are unstructured data.

Fixed schema → structured; varying fields → semi-structured; media and documents → unstructured.

📘 Source: [Identify data formats](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/2-data-formats)

</details>

## 8. `lp1m1-008`

A data team describes a 'Customer' entity. Which item is an attribute of that entity?

- **A.** The database server's host name
- **B.** The customer's phone number
- **C.** The nightly backup schedule
- **D.** The data center's Azure region

<details><summary>💡 Hint</summary>

An entity is the thing being described. Which option is a fact about the customer, not about the system?

</details>

<details><summary>✅ Answer</summary>

**B.** The customer's phone number

- A: The server name describes infrastructure, not the customer.
- B: Correct. Attributes are characteristics of an entity, such as name, address and phone number.
- C: A backup schedule is an operational setting.
- D: A region describes where data is hosted.

Entity = thing (customer); attribute = characteristic (phone number).

📘 Source: [Identify data formats](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/2-data-formats)

</details>

## 9. `lp1m1-009`

A manager asks which TWO items Learn lists as examples of unstructured data. (Select two.)

- **A.** Images
- **B.** A table of product prices
- **C.** Audio files
- **D.** JSON order documents

<details><summary>✅ Answer</summary>

**A.** Images  
**C.** Audio files

- A: Correct. Images are listed as unstructured data.
- B: A table with fixed columns is structured.
- C: Correct. Audio is listed as unstructured data.
- D: JSON documents are semi-structured.

Unstructured: documents, images, audio, video and binary files.

📘 Source: [Identify data formats](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/2-data-formats)

</details>

## 10. `lp1m1-010`

A company records sales transactions, product details and scanned invoices so it can analyze them later. According to Learn, what are the two broad categories of data store it could use?

- **A.** Tables and stored views
- **B.** File stores and databases
- **C.** Vector and graph indexes
- **D.** Hot and cool access tiers

<details><summary>💡 Hint</summary>

Think of two broad ways to keep data: as documents on disk, or in a managed system for records.

</details>

<details><summary>✅ Answer</summary>

**B.** File stores and databases

- A: Tables and views are database objects.
- B: Correct. Learn: the two broad categories of data store are file stores and databases.
- C: Vector and graph indexes help searches; they aren't the two categories of data store.
- D: Hot and cool are blob access tiers.

Data stores: file stores and databases.

📘 Source: [Identify data formats](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/2-data-formats)

</details>

## 11. `lp1m1-011`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Semi-structured data allows variation in fields between entity instances. | ☐ |
| Binary files are an example of structured data. | ☐ |
| AI applications use vector data to find semantically similar content. | ☐ |
| Structured data is most commonly represented as nested JSON documents. | ☐ |

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Semi-structured data allows variation in fields between entity instances. | Yes | That's the defining feature of semi-structured data. |
| Binary files are an example of structured data. | No | Binary files are listed as unstructured data. |
| AI applications use vector data to find semantically similar content. | Yes | Learn says so. |
| Structured data is most commonly represented as nested JSON documents. | No | Learn: structured data is most commonly tabular, rows and columns. |

Variation → semi-structured; binary → unstructured; vectors → semantic similarity.

📘 Source: [Identify data formats](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/2-data-formats)

</details>

## 12. `lp1m1-012`

An architect says, “Our product catalog is structured because it's in JSON.” Some products have sizes, others have voltage ratings, and some have neither. What's the best correction?

- **A.** JSON is unstructured by definition
- **B.** It's vector data, as it's machine-readable
- **C.** It's structured, as every record is JSON
- **D.** Fields vary per product, so it's semi-structured

<details><summary>💡 Hint</summary>

Compare the records with each other. Does the file type alone decide the category?

</details>

<details><summary>✅ Answer</summary>

**D.** Fields vary per product, so it's semi-structured

- A: JSON has structure, so it isn't unstructured.
- B: Vector data is a numerical representation of content.
- C: A shared format doesn't mean a fixed schema.
- D: Correct. Varying fields between instances is semi-structured data; JSON is a common format for it.

The format doesn't decide the category; whether fields are fixed or vary does.

📘 Source: [Identify data formats](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/2-data-formats)

</details>

## 13. `lp1m1-013`

Match each storage need to the data concept it relies on.

Choices: **Entity** · **Attribute** · **Embedding** · **Key value**

- A 'Product' thing the business tracks
- A product's colour or price
- Numbers that represent the meaning of a product description
- A CustomerID used by an Order table to point at a customer

<details><summary>💡 Hint</summary>

The thing itself, a fact about it, a numeric representation for AI, or a value that links tables?

</details>

<details><summary>✅ Answer</summary>

- A 'Product' thing the business tracks → **Entity**. Entities are things important to the organization.
- A product's colour or price → **Attribute**. Attributes are characteristics of an entity.
- Numbers that represent the meaning of a product description → **Embedding**. Embeddings are numerical representations of content.
- A CustomerID used by an Order table to point at a customer → **Key value**. Tables reference one another by key values.

Entities have attributes; tables link by keys; embeddings capture meaning as numbers.

📘 Source: [Identify data formats](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/2-data-formats)

</details>

## 14. `lp1m1-014`

A retailer wants to keep photos, a customer table and JSON clickstream events. Which statement fits Learn's descriptions?

- **A.** All three are structured, as they're digital
- **B.** All three are unstructured, as formats differ
- **C.** Unstructured, structured, semi-structured
- **D.** Photos are semi-structured, as files have names

<details><summary>💡 Hint</summary>

Take the three items in order and ask how much structure each one has.

</details>

<details><summary>✅ Answer</summary>

**C.** Unstructured, structured, semi-structured

- A: Being digital doesn't make data structured.
- B: The table has a fixed schema, so it's structured.
- C: Correct. Each matches Learn's definitions.
- D: A file name doesn't give the image content a structure.

Classify by structure, not by being digital or by file names.

📘 Source: [Identify data formats](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/2-data-formats)

</details>

## 15. `lp1m1-015`

A team is deciding how to classify data. Which TWO statements match Learn? (Select two.)

- **A.** Semi-structured data allows some variation
- **B.** Vector data is a type of relational table
- **C.** Unstructured data is stored as JSON documents
- **D.** Structured data has the same fields per record

<details><summary>✅ Answer</summary>

**A.** Semi-structured data allows some variation  
**D.** Structured data has the same fields per record

- A: Correct. Semi-structured data has some structure but allows variation.
- B: Vector data is a numerical representation, not a relational table.
- C: Unstructured data has no specific structure; JSON is semi-structured.
- D: Correct. A fixed schema means all data has the same fields.

Fixed fields → structured; some variation → semi-structured.

📘 Source: [Identify data formats](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/2-data-formats)

</details>

## 16. `lp1m1-016`

A team needs to share customer data with many different applications in a simple, human-readable format. Which format does Learn describe as a good choice?

- **A.** Delimited text such as CSV
- **B.** A raw binary BLOB
- **C.** Avro binary row blocks
- **D.** Parquet columnar files

<details><summary>✅ Answer</summary>

**A.** Delimited text such as CSV

- A: Correct. Delimited text is good for structured data accessed by a wide range of applications in a human-readable format.
- B: Raw binary must be interpreted by an application.
- C: Avro stores data as binary blocks, not human-readable text.
- D: Parquet is a columnar binary format optimized for analytics.

Human-readable + widely supported → CSV and other delimited text.

📘 Source: [Explore file storage](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/3-file-storage)

</details>

## 17. `lp1m1-017`

A data lake stores huge sales tables, and analysts usually read just a few columns. Which columnar format does Learn describe for this?

- **A.** XML
- **B.** Parquet
- **C.** Delimited CSV
- **D.** Avro

<details><summary>💡 Hint</summary>

Analysts read a few columns from huge tables. Which format keeps each column's values together?

</details>

<details><summary>✅ Answer</summary>

**B.** Parquet

- A: XML is a verbose text format.
- B: Correct. Parquet is a columnar format widely used in data lakes and lakehouses.
- C: CSV is row-oriented text.
- D: Avro is row-based.

Columnar, analytics in lakes → Parquet.

📘 Source: [Explore file storage](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/3-file-storage)

</details>

## 18. `lp1m1-018`

An app stores product photos and training videos as files. What do data professionals often call these files?

- **A.** Delimited (CSV) text files
- **B.** BLOBs (Binary Large Objects)
- **C.** NoSQL column families
- **D.** Semantic (OLAP) models

<details><summary>💡 Hint</summary>

To the storage system, these files are just large streams of ones and zeros.

</details>

<details><summary>✅ Answer</summary>

**B.** BLOBs (Binary Large Objects)

- A: Delimited files are text with separators.
- B: Correct. Raw binary data such as images, video and audio is often called a BLOB.
- C: Column families are a type of NoSQL database.
- D: Semantic models are analytical models.

Images, video, audio → BLOBs.

📘 Source: [Explore file storage](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/3-file-storage)

</details>

## 19. `lp1m1-019`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| XML has largely been superseded by the less verbose JSON format. | ☐ |
| Avro is a columnar file format. | ☐ |
| In JSON, collections are enclosed in angle brackets. | ☐ |

<details><summary>💡 Hint</summary>

JSON uses curly braces and square brackets. One of the Apache formats is row-based; check which.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| XML has largely been superseded by the less verbose JSON format. | Yes | Learn says so. |
| Avro is a columnar file format. | No | Avro is row-based. Parquet is columnar. |
| In JSON, collections are enclosed in angle brackets. | No | Collections use square brackets [..]; angle brackets are XML tags. |

XML → JSON; Avro row-based; JSON uses [ ] for collections.

📘 Source: [Explore file storage](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/3-file-storage)

</details>

## 20. `lp1m1-020`

A developer needs a format for customer data where each customer can have one or more contact methods nested inside. Which format does Learn describe as flexible for this?

- **A.** TSV
- **B.** JSON
- **C.** A BLOB
- **D.** Fixed-width text

<details><summary>💡 Hint</summary>

Nested, repeating details don't fit into flat rows. Which format is hierarchical and easy to read?

</details>

<details><summary>✅ Answer</summary>

**B.** JSON

- A: TSV is flat delimited text.
- B: Correct. JSON uses a hierarchical document schema; attributes can be objects or collections.
- C: A BLOB is raw binary, not a structured document.
- D: Fixed-width text gives each field a set number of characters, with no nesting.

Nested objects and collections → JSON.

📘 Source: [Explore file storage](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/3-file-storage)

</details>

## 21. `lp1m1-021`

A lakehouse team wants ACID transactions and data versioning on files in its data lake. Which format adds this on top of Parquet?

- **A.** Avro
- **B.** Delta Lake
- **C.** CSV with headers
- **D.** XML files

<details><summary>💡 Hint</summary>

The team already has Parquet files. Which format adds a transaction log on top of them?

</details>

<details><summary>✅ Answer</summary>

**B.** Delta Lake

- A: Avro is a row-based format without a transaction log.
- B: Correct. Delta Lake builds on Parquet by adding a transaction log for ACID, versioning and reliable updates.
- C: CSV has no transaction support.
- D: XML is a markup format.

Parquet + transaction log = Delta Lake.

📘 Source: [Explore file storage](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/3-file-storage)

</details>

## 22. `lp1m1-022`

A streaming system wants to minimize storage and network bandwidth. Each file should carry a header describing its structure, with the data stored as binary blocks. Which format fits?

- **A.** XML
- **B.** CSV
- **C.** Parquet
- **D.** Avro

<details><summary>💡 Hint</summary>

Binary blocks plus a header that describes the structure: this is the row-based Apache format.

</details>

<details><summary>✅ Answer</summary>

**D.** Avro

- A: XML is verbose text, the opposite of minimal bandwidth.
- B: CSV is plain text; it doesn't store binary record blocks with a schema header.
- C: Parquet is columnar with row groups; it doesn't use a JSON header.
- D: Correct. Avro has a JSON header describing the data, stores binary blocks of records, and is good for compression and minimizing bandwidth.

Row-based, JSON header, binary blocks, low bandwidth → Avro.

📘 Source: [Explore file storage](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/3-file-storage)

</details>

## 23. `lp1m1-023`

Match each file format to its description.

Choices: **Parquet** · **Avro** · **Delta Lake** · **CSV**

- Columnar format with row groups and chunk metadata
- Row-based format with a JSON header and binary data
- Parquet plus a transaction log
- Fields separated by commas, rows by new lines

<details><summary>✅ Answer</summary>

- Columnar format with row groups and chunk metadata → **Parquet**. Parquet is columnar with row groups.
- Row-based format with a JSON header and binary data → **Avro**. Avro stores a JSON header and binary blocks.
- Parquet plus a transaction log → **Delta Lake**. Delta Lake adds a transaction log for ACID and versioning.
- Fields separated by commas, rows by new lines → **CSV**. CSV is comma-separated values.

Parquet columnar; Avro row-based; Delta adds a log; CSV is delimited text.

📘 Source: [Explore file storage](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/3-file-storage)

</details>

## 24. `lp1m1-024`

An architect is choosing a file format. Which TWO factors does Learn say affect the choice? (Select two.)

- **A.** The number of people in the IT team
- **B.** The type of data being stored
- **C.** Human-readable vs optimized files
- **D.** The color scheme of the reporting tool

<details><summary>💡 Hint</summary>

Think about what you're storing, and whether people or programs will read the file.

</details>

<details><summary>✅ Answer</summary>

**B.** The type of data being stored  
**C.** Human-readable vs optimized files

- A: Team size isn't a listed factor.
- B: Correct. Structured, semi-structured or unstructured data affects the format.
- C: Correct. Human readability vs efficient storage and processing is a listed factor.
- D: Report colors don't affect file format.

Factors: data type, apps that read/write it, human-readable vs optimized.

📘 Source: [Explore file storage](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/3-file-storage)

</details>

## 25. `lp1m1-025`

A legacy partner system sends customer data with tags in angle brackets, like `<Customer name="Joe">`. Which format is this?

- **A.** XML
- **B.** Avro
- **C.** Parquet
- **D.** JSON

<details><summary>✅ Answer</summary>

**A.** XML

- A: Correct. XML uses tags enclosed in angle brackets to define elements and attributes.
- B: Avro stores binary data with a JSON header.
- C: Parquet is a binary columnar format.
- D: JSON uses braces and square brackets.

Angle-bracket tags → XML.

📘 Source: [Explore file storage](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/3-file-storage)

</details>

## 26. `lp1m1-026`

Why can an application read just a few columns from a large Parquet file quickly?

- **A.** It keeps all of the data in one JSON header
- **B.** It converts the data to XML when queried
- **C.** Metadata points apps to the right chunks
- **D.** It stores every row as a separate text line

<details><summary>💡 Hint</summary>

Parquet files carry information about where each column's values are stored.

</details>

<details><summary>✅ Answer</summary>

**C.** Metadata points apps to the right chunks

- A: A JSON header describing the data is an Avro feature.
- B: Parquet doesn't convert to XML.
- C: Correct. Parquet stores column data together in row groups, and metadata helps apps find the right chunk and columns.
- D: Row-per-line text is CSV, not Parquet.

Parquet: columnar row groups + metadata = efficient column reads.

📘 Source: [Explore file storage](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/3-file-storage)

</details>

## 27. `lp1m1-027`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Fixed-width data allocates a fixed number of characters to each field. | ☐ |
| Delta Lake is a proprietary format that replaces Parquet files with a database. | ☐ |
| Human-readable formats are typically optimized for storage space and processing. | ☐ |
| Parquet supports efficient compression and encoding schemes. | ☐ |

<details><summary>💡 Hint</summary>

Readable by people and efficient for machines are usually opposite goals. Delta Lake builds on Parquet.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Fixed-width data allocates a fixed number of characters to each field. | Yes | Learn lists fixed-width as a delimited-text style format. |
| Delta Lake is a proprietary format that replaces Parquet files with a database. | No | Delta Lake is open source and builds on Parquet files with a transaction log. |
| Human-readable formats are typically optimized for storage space and processing. | No | Learn says they're typically not optimized; optimized formats were developed for that. |
| Parquet supports efficient compression and encoding schemes. | Yes | Learn says so. |

Fixed-width text; Delta is open source on Parquet; readable ≠ optimized; Parquet compresses well.

📘 Source: [Explore file storage](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/3-file-storage)

</details>

## 28. `lp1m1-028`

Match each scenario to the best format from Learn.

Choices: **CSV** · **JSON** · **Parquet** · **Avro** · **Delta Lake**

- Export a simple list of customers for a spreadsheet user
- Store API responses with nested, varying attributes
- Analytics tables in a data lake read by column
- Compact row records with a schema header for messaging
- Lake tables that need versioning and reliable updates

<details><summary>✅ Answer</summary>

- Export a simple list of customers for a spreadsheet user → **CSV**. Human-readable delimited text.
- Store API responses with nested, varying attributes → **JSON**. JSON handles hierarchical, semi-structured data.
- Analytics tables in a data lake read by column → **Parquet**. Parquet is columnar for lakes and lakehouses.
- Compact row records with a schema header for messaging → **Avro**. Avro: row-based, JSON header, low bandwidth.
- Lake tables that need versioning and reliable updates → **Delta Lake**. Delta Lake adds ACID transactions and versioning.

Pick by readability, structure, access pattern and the need for transactions.

📘 Source: [Explore file storage](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/3-file-storage)

</details>

## 29. `lp1m1-029`

A data team's lake tables keep getting corrupted when two jobs update the same Parquet files at once. Which change from this unit addresses this?

- **A.** Rename every file with a .blob extension
- **B.** Store the tables in Delta Lake format with its log
- **C.** Switch the tables to fixed-width text files
- **D.** Convert all of the Parquet files to XML

<details><summary>✅ Answer</summary>

**B.** Store the tables in Delta Lake format with its log

- A: A file extension doesn't add transactions.
- B: Correct. Delta Lake adds a transaction log to Parquet, enabling ACID transactions and reliable updates.
- C: Fixed-width text has no transaction support.
- D: XML has no transaction support.

Reliable concurrent updates on a lake → Delta Lake's transaction log.

📘 Source: [Explore file storage](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/3-file-storage)

</details>

## 30. `lp1m1-030`

A lakehouse architect compares Parquet and Avro. Which TWO statements are correct? (Select two.)

- **A.** Both are Apache projects
- **B.** Parquet is columnar and Avro is row-based
- **C.** Avro stores data as human-readable CSV
- **D.** Parquet stores its schema in a JSON header

<details><summary>💡 Hint</summary>

One format is arranged for reading columns, the other for writing records. Which foundation maintains them?

</details>

<details><summary>✅ Answer</summary>

**A.** Both are Apache projects  
**B.** Parquet is columnar and Avro is row-based

- A: Correct. Learn describes both as Apache projects.
- B: Correct. Parquet is columnar; Avro is row-based.
- C: Avro stores data as binary blocks.
- D: A JSON header is Avro's approach; Parquet uses metadata in the file.

Both Apache; Parquet columnar; Avro row-based with a JSON header.

📘 Source: [Explore file storage](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/3-file-storage)

</details>

## 31. `lp1m1-031`

A data engineer receives files where tabs separate the fields. What does Learn call this format?

- **A.** Fixed-width data
- **B.** Tab-separated values (TSV)
- **C.** Avro
- **D.** Comma-separated (CSV)

<details><summary>💡 Hint</summary>

The name of the format comes from the character that separates the fields.

</details>

<details><summary>✅ Answer</summary>

**B.** Tab-separated values (TSV)

- A: Fixed-width allocates a fixed number of characters per field.
- B: Correct. TSV uses tabs to separate fields.
- C: Avro is binary with a JSON header.
- D: CSV uses commas.

Tabs → TSV; commas → CSV; fixed character counts → fixed-width.

📘 Source: [Explore file storage](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/3-file-storage)

</details>

## 32. `lp1m1-032`

An app stores each user session as a unique session ID plus a value that can be in any format. Which type of non-relational database is this?

- **A.** Relational
- **B.** Column family
- **C.** Key-value
- **D.** Graph

<details><summary>💡 Hint</summary>

A unique ID and a value in any format: the database doesn't look inside the value.

</details>

<details><summary>✅ Answer</summary>

**C.** Key-value

- A: Relational databases use tables with a fixed schema.
- B: Column family databases group columns into families.
- C: Correct. Each record is a unique key and an associated value in any format.
- D: Graph databases store nodes and links.

Unique key + any value → key-value database.

📘 Source: [Explore databases](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/4-databases)

</details>

## 33. `lp1m1-033`

A social app stores people as nodes with links that show who follows whom. Which database type fits?

- **A.** Column family database
- **B.** Key-value database
- **C.** Graph database
- **D.** Delimited file

<details><summary>💡 Hint</summary>

The links between people are as important as the people.

</details>

<details><summary>✅ Answer</summary>

**C.** Graph database

- A: Column families group related columns.
- B: Key-value stores a key and a value, with no relationships.
- C: Correct. Graph databases store entities as nodes with links defining relationships.
- D: A delimited file isn't a database type.

Nodes + relationships → graph.

📘 Source: [Explore databases](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/4-databases)

</details>

## 34. `lp1m1-034`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Relational databases are commonly used to store and query structured data. | ☐ |
| Non-relational databases can't support any variant of SQL. | ☐ |
| SQL is a proprietary language that's different in every database system. | ☐ |

<details><summary>💡 Hint</summary>

SQL is an international standard, and some NoSQL systems support a version of it.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Relational databases are commonly used to store and query structured data. | Yes | Learn says so. |
| Non-relational databases can't support any variant of SQL. | No | Some NoSQL databases support a variant of SQL. |
| SQL is a proprietary language that's different in every database system. | No | SQL is based on an ANSI standard, so it's similar across systems. |

Relational for structured data; NoSQL; SQL is ANSI-based.

📘 Source: [Explore databases](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/4-databases)

</details>

## 35. `lp1m1-035`

A catalog stores each product as a JSON document that the database can parse and query. Which database type is this?

- **A.** Graph database
- **B.** Document database
- **C.** Relational database
- **D.** Column family database

<details><summary>💡 Hint</summary>

The database understands the JSON and can query inside it.

</details>

<details><summary>✅ Answer</summary>

**B.** Document database

- A: Graph databases store nodes and links.
- B: Correct. Document databases are key-value databases where the value is a JSON document.
- C: Relational databases use tables, not JSON documents.
- D: Column family databases group columns.

Key + queryable JSON document → document database.

📘 Source: [Explore databases](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/4-databases)

</details>

## 36. `lp1m1-036`

In a relational database, how does a sales order record show which customer placed it?

- **A.** It stores a picture of the customer in the order
- **B.** It references the customer's primary key value
- **C.** It links customer nodes with relationship edges
- **D.** It copies the customer's full details into the order

<details><summary>💡 Hint</summary>

The order doesn't repeat the customer's details. What small piece of information is enough to find them?

</details>

<details><summary>✅ Answer</summary>

**B.** It references the customer's primary key value

- A: Pictures aren't how relational tables relate records.
- B: Correct. Each entity has a primary key, and keys reference the entity in other tables.
- C: Nodes and edges describe graph databases.
- D: Copying details into every order is the duplication normalization avoids.

Orders reference customers by key.

📘 Source: [Explore databases](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/4-databases)

</details>

## 37. `lp1m1-037`

A DBA explains normalization to a junior. Which statement matches Learn?

- **A.** Each customer's details are stored once, by key
- **B.** All primary and foreign keys are removed
- **C.** Customer details are repeated in every order row
- **D.** Every table is converted into JSON documents

<details><summary>✅ Answer</summary>

**A.** Each customer's details are stored once, by key

- A: Correct. Normalization, in part, eliminates duplicate data values using keys.
- B: Keys are what make normalization possible.
- C: That's the duplication normalization removes.
- D: Normalization doesn't convert data to JSON.

Normalization: store once, reference by key.

📘 Source: [Explore databases](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/4-databases)

</details>

## 38. `lp1m1-038`

Match each non-relational database type to its description.

Choices: **Key-value** · **Document** · **Column family** · **Graph**

- Records are a unique key and a value in any format
- The value is a JSON document the system can query
- Columns are divided into groups of related columns
- Entities are nodes with links between them

<details><summary>✅ Answer</summary>

- Records are a unique key and a value in any format → **Key-value**. That's key-value.
- The value is a JSON document the system can query → **Document**. That's a document database.
- Columns are divided into groups of related columns → **Column family**. That's a column family database.
- Entities are nodes with links between them → **Graph**. That's a graph database.

Four common NoSQL types: key-value, document, column family, graph.

📘 Source: [Explore databases](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/4-databases)

</details>

## 39. `lp1m1-039`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| A document database is a specific form of key-value database. | ☐ |
| Some NoSQL databases support a variant of the SQL language. | ☐ |
| Column family databases store data as nodes and links. | ☐ |

<details><summary>💡 Hint</summary>

Nodes and links describe one type of database; groups of columns describe another.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| A document database is a specific form of key-value database. | Yes | Learn describes it that way. |
| Some NoSQL databases support a variant of the SQL language. | Yes | That's why 'NoSQL' isn't literally 'no SQL'. |
| Column family databases store data as nodes and links. | No | That's a graph database. Column families group related columns. |

Document ⊂ key-value; NoSQL may support SQL variants; column families group columns.

📘 Source: [Explore databases](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/4-databases)

</details>

## 40. `lp1m1-040`

A company stores customer rows where columns are grouped into an 'identity' set (name, date of birth) and an 'address' set (street, city). Which database type is this?

- **A.** Key-value database
- **B.** Document (JSON) database
- **C.** Graph database of nodes
- **D.** Column family database

<details><summary>✅ Answer</summary>

**D.** Column family database

- A: Key-value databases don't group columns.
- B: Document databases store JSON documents.
- C: Graph databases store nodes and links.
- D: Correct. Column family databases divide columns into logically related groups.

Logically related column groups → column family.

📘 Source: [Explore databases](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/4-databases)

</details>

## 41. `lp1m1-041`

Match each requirement to the best database type.

Choices: **Relational** · **Key-value** · **Document** · **Graph**

- Orders and customers in tables linked by keys, queried with SQL
- Fast lookup of a shopping cart by its cart ID
- Products with different attributes stored as JSON
- Find all friends of friends in a network

<details><summary>💡 Hint</summary>

Fixed tables, simple lookups, JSON you can query, or relationships? Match each need.

</details>

<details><summary>✅ Answer</summary>

- Orders and customers in tables linked by keys, queried with SQL → **Relational**. Structured data in related tables → relational.
- Fast lookup of a shopping cart by its cart ID → **Key-value**. Lookup by unique key → key-value.
- Products with different attributes stored as JSON → **Document**. Queryable JSON → document.
- Find all friends of friends in a network → **Graph**. Relationships → graph.

Choose by data shape and how you query it.

📘 Source: [Explore databases](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/4-databases)

</details>

## 42. `lp1m1-042`

A team compares relational and non-relational databases. Which TWO statements are correct? (Select two.)

- **A.** Relational tables use primary keys for each row
- **B.** Graph databases are a kind of relational database
- **C.** NoSQL databases don't apply a relational schema
- **D.** Key-value values are required to be JSON documents

<details><summary>💡 Hint</summary>

One statement is about how rows are identified. The other is about what non-relational systems leave out.

</details>

<details><summary>✅ Answer</summary>

**A.** Relational tables use primary keys for each row  
**C.** NoSQL databases don't apply a relational schema

- A: Correct. Each instance is assigned a primary key.
- B: Graph databases are a type of non-relational database.
- C: Correct. That's Learn's definition of non-relational databases.
- D: Key-value values can be in any format; JSON values make it a document database.

Keys in relational; no relational schema in NoSQL.

📘 Source: [Explore databases](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/4-databases)

</details>

## 43. `lp1m1-043`

A developer says, “A file system on a laptop is the same as a database.” What does Learn say?

- **A.** Loosely, but a database is a system for records
- **B.** Yes, there's no difference between them at all
- **C.** No, because databases are used to store files
- **D.** No, because file systems can't store any data

<details><summary>💡 Hint</summary>

In the widest sense the developer has a point. What does the word usually mean to data professionals?

</details>

<details><summary>✅ Answer</summary>

**A.** Loosely, but a database is a system for records

- A: Correct. Learn: simplistically a file system is a kind of database, but professionally we mean a dedicated system for data records.
- B: Learn draws a distinction for professional use.
- C: Databases manage records, not just files.
- D: File systems do store data, as files.

Professional meaning: a dedicated system for managing data records.

📘 Source: [Explore databases](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/4-databases)

</details>

## 44. `lp1m1-044`

A developer queries tables of customers and orders using a language based on an ANSI standard. Which language is this?

- **A.** Avro
- **B.** JSON
- **C.** SQL
- **D.** XML

<details><summary>✅ Answer</summary>

**C.** SQL

- A: Avro is a file format.
- B: JSON is a data format.
- C: Correct. Relational tables are managed and queried using SQL, based on an ANSI standard.
- D: XML is a markup format.

Relational databases → SQL.

📘 Source: [Explore databases](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/4-databases)

</details>

## 45. `lp1m1-045`

A bank's system debits one account and credits another. If the credit fails, the debit is undone too. Which ACID property is this?

- **A.** Durability
- **B.** Consistency
- **C.** Atomicity
- **D.** Isolation

<details><summary>💡 Hint</summary>

Both steps succeed, or neither does. Which property treats the transaction as a single unit?

</details>

<details><summary>✅ Answer</summary>

**C.** Atomicity

- A: Durability is about committed transactions surviving restarts.
- B: Consistency is about valid states, but all-or-nothing is atomicity.
- C: Correct. Atomicity: the transaction succeeds completely or fails completely.
- D: Isolation is about concurrent transactions not interfering.

All or nothing → atomicity.

📘 Source: [Explore transactional data processing](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/5-transactional-data-processing)

</details>

## 46. `lp1m1-046`

After a transfer is committed, the database server loses power. When it restarts, the new balances are still there. Which ACID property is this?

- **A.** Atomicity
- **B.** Isolation
- **C.** Concurrency
- **D.** Durability

<details><summary>💡 Hint</summary>

The change was saved and survived a power cut.

</details>

<details><summary>✅ Answer</summary>

**D.** Durability

- A: Atomicity is all-or-nothing.
- B: Isolation keeps concurrent transactions apart.
- C: Concurrency isn't one of the ACID properties.
- D: Correct. Durability: once committed, a transaction remains committed.

Committed survives a restart → durability.

📘 Source: [Explore transactional data processing](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/5-transactional-data-processing)

</details>

## 47. `lp1m1-047`

A retail till system records millions of small sales a day, with fast reads and writes. What is this kind of work called?

- **A.** Online Transactional Processing (OLTP)
- **B.** Online Analytical Processing (OLAP)
- **C.** Data visualization in dashboards
- **D.** Batch reporting on historical data

<details><summary>💡 Hint</summary>

Many small, fast reads and writes that record business events as they happen.

</details>

<details><summary>✅ Answer</summary>

**A.** Online Transactional Processing (OLTP)

- A: Correct. High-volume, small transactions with fast access is OLTP.
- B: OLAP is for analytical, read-mostly queries.
- C: Visualization is presenting data.
- D: Batch reporting is analytical.

Many small, fast transactions → OLTP.

📘 Source: [Explore transactional data processing](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/5-transactional-data-processing)

</details>

## 48. `lp1m1-048`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| A transaction is a small, discrete unit of work. | ☐ |
| OLTP databases are optimized for reads, not writes. | ☐ |
| OLTP systems are mainly used for read-only historical reporting. | ☐ |

<details><summary>💡 Hint</summary>

These systems record live business activity, so they must handle changes as well as lookups.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| A transaction is a small, discrete unit of work. | Yes | Learn describes it this way. |
| OLTP databases are optimized for reads, not writes. | No | They're optimized for both reads and writes (CRUD). |
| OLTP systems are mainly used for read-only historical reporting. | No | OLTP supports live line of business applications; historical reporting is analytical. |

Small units of work, read and write, LOB apps.

📘 Source: [Explore transactional data processing](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/5-transactional-data-processing)

</details>

## 49. `lp1m1-049`

An order app creates, retrieves, updates and deletes order records all day. What does Learn call these operations?

- **A.** DAX operations
- **B.** ETL operations
- **C.** OLAP operations
- **D.** CRUD operations

<details><summary>💡 Hint</summary>

Take the first letter of each operation: create, retrieve, update, delete.

</details>

<details><summary>✅ Answer</summary>

**D.** CRUD operations

- A: DAX is a Power BI expression language.
- B: ETL is extract, transform, load for analytics.
- C: OLAP is analytical aggregation.
- D: Correct. Create, retrieve, update and delete are CRUD operations.

OLTP supports CRUD.

📘 Source: [Explore transactional data processing](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/5-transactional-data-processing)

</details>

## 50. `lp1m1-050`

While money is moving from Account A to Account B, another query checks both balances. It must never see A's new balance with B's old balance. Which ACID property ensures this?

- **A.** Durability
- **B.** Normalization
- **C.** Isolation
- **D.** Atomicity

<details><summary>✅ Answer</summary>

**C.** Isolation

- A: Durability is about surviving restarts.
- B: Normalization is a design technique, not an ACID property.
- C: Correct. Isolation: concurrent transactions can't interfere, so the balance check sees a consistent state.
- D: Atomicity is all-or-nothing for one transaction.

Concurrent transactions don't see each other's partial work → isolation.

📘 Source: [Explore transactional data processing](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/5-transactional-data-processing)

</details>

## 51. `lp1m1-051`

A transfer of $40 from A ($100) to B ($50) completes. Which result reflects consistency?

- **A.** Both accounts show a balance of $150
- **B.** A shows $60 and B shows $90
- **C.** A shows $60 and B still shows $50
- **D.** A still shows $100 and B shows $90

<details><summary>💡 Hint</summary>

The total before the transfer is $150. Which result keeps that total and moves the $40?

</details>

<details><summary>✅ Answer</summary>

**B.** A shows $60 and B shows $90

- A: The total money would have changed, which is invalid.
- B: Correct. The database moves from one valid state to another, reflecting the full transfer.
- C: Money left A but never reached B, an invalid state.
- D: Money reached B without leaving A, an invalid state.

Consistency: the completed state reflects the transfer correctly.

📘 Source: [Explore transactional data processing](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/5-transactional-data-processing)

</details>

## 52. `lp1m1-052`

Match each situation to the ACID property it shows.

Choices: **Atomicity** · **Consistency** · **Isolation** · **Durability**

- If the credit step fails, the debit is rolled back
- The database only moves between valid states
- Two cashiers' transactions don't interfere
- A committed sale survives a server restart

<details><summary>💡 Hint</summary>

All or nothing, valid states, no interference, or survives a restart?

</details>

<details><summary>✅ Answer</summary>

- If the credit step fails, the debit is rolled back → **Atomicity**. All or nothing.
- The database only moves between valid states → **Consistency**. Valid state to valid state.
- Two cashiers' transactions don't interfere → **Isolation**. Concurrent transactions are isolated.
- A committed sale survives a server restart → **Durability**. Committed stays committed.

A-C-I-D: all-or-nothing, valid states, no interference, survives restarts.

📘 Source: [Explore transactional data processing](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/5-transactional-data-processing)

</details>

## 53. `lp1m1-053`

A payments company describes its OLTP system. Which TWO statements match Learn? (Select two.)

- **A.** It's a read-mostly store of historical data
- **B.** Data must be accessible quickly
- **C.** It can handle many millions of transactions a day
- **D.** It's optimized for pre-aggregated reports

<details><summary>💡 Hint</summary>

Think of card payments: how many happen each day, and how long can a shopper wait?

</details>

<details><summary>✅ Answer</summary>

**B.** Data must be accessible quickly  
**C.** It can handle many millions of transactions a day

- A: Read-only historical stores describe analytical systems.
- B: Correct. Data being processed has to be accessible quickly.
- C: Correct. Transactional systems are often high-volume.
- D: Pre-aggregated reports describe OLAP/semantic models.

OLTP: high volume, fast access, reads and writes.

📘 Source: [Explore transactional data processing](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/5-transactional-data-processing)

</details>

## 54. `lp1m1-054`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Atomicity means a transaction succeeds completely or fails completely. | ☐ |
| Durability means concurrent transactions can't interfere with one another. | ☐ |
| OLTP work is often high-volume with many small transactions. | ☐ |
| Consistency allows a transaction to leave data in an invalid state if it's committed quickly. | ☐ |

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Atomicity means a transaction succeeds completely or fails completely. | Yes | That's atomicity. |
| Durability means concurrent transactions can't interfere with one another. | No | That's isolation. Durability means committed transactions stay committed. |
| OLTP work is often high-volume with many small transactions. | Yes | Learn says so. |
| Consistency allows a transaction to leave data in an invalid state if it's committed quickly. | No | Consistency means data moves only from one valid state to another. |

Keep each ACID letter straight.

📘 Source: [Explore transactional data processing](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/5-transactional-data-processing)

</details>

## 55. `lp1m1-055`

A ticketing site sells the last seat to two buyers at the same moment, and both purchases appear to succeed. Which ACID property was not enforced?

- **A.** Isolation
- **B.** Durability
- **C.** Atomicity
- **D.** Normalization

<details><summary>💡 Hint</summary>

Two transactions ran at the same time and didn't notice each other.

</details>

<details><summary>✅ Answer</summary>

**A.** Isolation

- A: Correct. Isolation stops concurrent transactions interfering, so two buyers can't both take the same seat.
- B: Durability is about committed data surviving restarts.
- C: Atomicity is about each transaction being all-or-nothing.
- D: Normalization is about table design, not concurrency.

Concurrent transactions interfering → isolation problem.

📘 Source: [Explore transactional data processing](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/5-transactional-data-processing)

</details>

## 56. `lp1m1-056`

Put the states of Learn's $40 bank transfer in order, from start to after a power cut.

- Server restarts; balances are still A $60, B $90
- Starting balances: A $100, B $50
- Transaction committed: A $60, B $90
- Transaction in progress; other queries still see consistent balances

<details><summary>💡 Hint</summary>

Begin before the transfer, then in progress, then saved. What should a restart not change?

</details>

<details><summary>✅ Answer</summary>

1. Starting balances: A $100, B $50
2. Transaction in progress; other queries still see consistent balances
3. Transaction committed: A $60, B $90
4. Server restarts; balances are still A $60, B $90

Isolation keeps the in-progress state hidden, consistency moves data between valid states, and durability keeps the committed result after a restart.

📘 Source: [Explore transactional data processing](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/5-transactional-data-processing)

</details>

## 57. `lp1m1-057`

An architect is deciding whether a workload is OLTP. Which TWO signs point to OLTP? (Select two.)

- **A.** Records are created, updated and deleted continuously
- **B.** A live line of business application uses the data
- **C.** Queries mostly scan years of history for trends
- **D.** Data is aggregated into an OLAP model

<details><summary>✅ Answer</summary>

**A.** Records are created, updated and deleted continuously  
**B.** A live line of business application uses the data

- A: Correct. CRUD operations are the core of OLTP.
- B: Correct. OLTP supports live LOB applications.
- C: Scanning history for trends is analytical work.
- D: Pre-aggregated semantic models are for analytics.

CRUD + live LOB app → OLTP.

📘 Source: [Explore transactional data processing](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/5-transactional-data-processing)

</details>

## 58. `lp1m1-058`

A developer says, “If the debit succeeds but the credit fails, we'll just leave the debit in place and fix it tomorrow.” Which ACID property does this break?

- **A.** Atomicity
- **B.** Durability
- **C.** Isolation
- **D.** Indexing

<details><summary>✅ Answer</summary>

**A.** Atomicity

- A: Correct. Atomicity requires both actions to complete, or neither.
- B: Durability is about committed data surviving.
- C: Isolation is about concurrent transactions.
- D: Indexing isn't an ACID property.

Half a transaction left in place breaks atomicity.

📘 Source: [Explore transactional data processing](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/5-transactional-data-processing)

</details>

## 59. `lp1m1-059`

A company stores years of sales history in a read-mostly system so analysts can find trends. What kind of processing is this?

- **A.** Point-of-sale processing
- **B.** Transactional processing (OLTP)
- **C.** Analytical processing
- **D.** CRUD processing

<details><summary>💡 Hint</summary>

History, mostly reads, looking for trends. Is this recording business events or studying them?

</details>

<details><summary>✅ Answer</summary>

**C.** Analytical processing

- A: Point-of-sale is a transactional workload.
- B: OLTP handles live, small transactions.
- C: Correct. Analytical processing uses read-only or read-mostly systems with vast historical data.
- D: CRUD describes OLTP operations.

Historical, read-mostly, trends → analytical.

📘 Source: [Explore analytical data processing](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/6-analytical-processing)

</details>

## 60. `lp1m1-060`

A team loads raw data into a lakehouse first and transforms it afterward. What is this pattern called?

- **A.** OLTP
- **B.** CRUD
- **C.** ETL
- **D.** ELT

<details><summary>💡 Hint</summary>

Write down the order of the steps: extract, then load, then transform.

</details>

<details><summary>✅ Answer</summary>

**D.** ELT

- A: OLTP is transactional processing.
- B: CRUD is create, retrieve, update, delete.
- C: ETL transforms before loading.
- D: Correct. Extract and load first, transform afterward is ELT, common in modern lakehouses.

Load then transform → ELT.

📘 Source: [Explore analytical data processing](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/6-analytical-processing)

</details>

## 61. `lp1m1-061`

Business users want dashboards where sales totals by region, city and address load instantly. Which store does Learn's analytical processing unit describe as aggregated for fast summaries?

- **A.** A delimited CSV export
- **B.** A data lake of raw files
- **C.** An OLAP model (semantic model)
- **D.** An OLTP order database

<details><summary>💡 Hint</summary>

Totals by region, city and address load fast when they were worked out in advance.

</details>

<details><summary>✅ Answer</summary>

**C.** An OLAP model (semantic model)

- A: A CSV file isn't pre-aggregated.
- B: A data lake holds raw files, not pre-aggregated totals.
- C: Correct. Learn describes the OLAP (semantic) model as aggregated across dimensions, so summaries return quickly and you can drill up or down.
- D: OLTP databases handle live transactions.

Pre-aggregated, drill up/down → semantic (OLAP) model.

📘 Source: [Explore analytical data processing](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/6-analytical-processing)

</details>

## 62. `lp1m1-062`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| A data warehouse stores data in a relational schema optimized for read operations. | ☐ |
| A semantic model was historically called a cube. | ☐ |
| Data lakes are designed for small volumes of data. | ☐ |

<details><summary>💡 Hint</summary>

Data lakes are known for holding large volumes of files. "Cube" is an older word.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| A data warehouse stores data in a relational schema optimized for read operations. | Yes | Learn says so. |
| A semantic model was historically called a cube. | Yes | Learn: OLAP model, semantic model, historically a cube. |
| Data lakes are designed for small volumes of data. | No | Data lakes are common where large volumes of file-based data must be analyzed. |

Warehouse reads; semantic model = cube; lakes for large volumes.

📘 Source: [Explore analytical data processing](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/6-analytical-processing)

</details>

## 63. `lp1m1-063`

A data scientist wants to explore raw data files directly to build a model. Where does Learn say data scientists typically work?

- **A.** In the semantic model alone
- **B.** In the OLTP database
- **C.** In the data lake
- **D.** In printed reports

<details><summary>✅ Answer</summary>

**C.** In the data lake

- A: Business users typically consume semantic models.
- B: OLTP databases support live apps.
- C: Correct. Data scientists might work directly with data files in a data lake.
- D: Printed reports are for consumers of insights.

Data scientists → files in the lake.

📘 Source: [Explore analytical data processing](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/6-analytical-processing)

</details>

## 64. `lp1m1-064`

An architect wants flexible, scalable file storage with the relational querying of a warehouse. Which store does Learn describe?

- **A.** A data lakehouse
- **B.** A key-value database
- **C.** An OLTP database
- **D.** A BLOB

<details><summary>💡 Hint</summary>

It combines two stores, and its name combines them too.

</details>

<details><summary>✅ Answer</summary>

**A.** A data lakehouse

- A: Correct. Lakehouses combine a data lake's storage with a warehouse's relational querying semantics.
- B: Key-value databases are NoSQL operational stores.
- C: OLTP databases handle transactions.
- D: A BLOB is a binary file.

Lake storage + warehouse querying → lakehouse.

📘 Source: [Explore analytical data processing](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/6-analytical-processing)

</details>

## 65. `lp1m1-065`

Match each person to where Learn says they typically work.

Choices: **Data lake files** · **Data warehouse tables** · **Pre-aggregated reports and dashboards**

- Data scientist exploring and modeling data
- Data analyst producing complex reports
- Business user checking monthly results

<details><summary>✅ Answer</summary>

- Data scientist exploring and modeling data → **Data lake files**. Data scientists work directly with files in the lake.
- Data analyst producing complex reports → **Data warehouse tables**. Analysts query warehouse tables.
- Business user checking monthly results → **Pre-aggregated reports and dashboards**. Business users consume pre-aggregated data.

Different users work at different stages of the architecture.

📘 Source: [Explore analytical data processing](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/6-analytical-processing)

</details>

## 66. `lp1m1-066`

In a semantic model, total sales revenue is calculated for each combination of date, customer and product. What are the date, customer and product called?

- **A.** Measures
- **B.** Fact rows
- **C.** Primary keys
- **D.** Dimensions

<details><summary>💡 Hint</summary>

Revenue is the number. What do you call the things you slice it by?

</details>

<details><summary>✅ Answer</summary>

**D.** Dimensions

- A: Measures are the aggregated numbers, such as revenue.
- B: Fact tables provide the measures.
- C: Primary keys identify rows; they aren't the analysis axes.
- D: Correct. Measures are aggregated across intersections of dimensions such as date, customer and product.

Measures (numbers) are aggregated by dimensions (date, customer, product).

📘 Source: [Explore analytical data processing](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/6-analytical-processing)

</details>

## 67. `lp1m1-067`

A team chooses where to keep historical data for analytics. Which TWO statements about analytical stores match Learn? (Select two.)

- **A.** Data warehouses use a relational schema optimized for reads
- **B.** Data warehouses are optimized for many small writes
- **C.** Data lakes hold pre-aggregated totals
- **D.** Data lakes suit large volumes of file-based data

<details><summary>✅ Answer</summary>

**A.** Data warehouses use a relational schema optimized for reads  
**D.** Data lakes suit large volumes of file-based data

- A: Correct. Warehouses store data relationally, optimized for read operations such as reporting.
- B: Many small writes describe OLTP systems.
- C: Pre-aggregated totals describe semantic models; lakes hold files.
- D: Correct. Data lakes are common where large volumes of file-based data must be collected and analyzed.

Lakes for large file-based data; warehouses relational and read-optimized.

📘 Source: [Explore analytical data processing](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/6-analytical-processing)

</details>

## 68. `lp1m1-068`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Lakehouse table schemas are fully normalized, with no duplication allowed. | ☐ |
| Analytics can be based on a snapshot of data at a point in time. | ☐ |
| ETL means data is loaded first and transformed afterward. | ☐ |
| Because an OLAP model is pre-aggregated, summary queries run quickly. | ☐ |

<details><summary>💡 Hint</summary>

In ETL the letters give the order. Analytical tables often accept some duplication in exchange for faster reads.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Lakehouse table schemas are fully normalized, with no duplication allowed. | No | Learn: lakehouse schemas may require some denormalization (some duplication) to make queries faster. |
| Analytics can be based on a snapshot of data at a point in time. | Yes | Or on a series of snapshots. |
| ETL means data is loaded first and transformed afterward. | No | That's ELT. ETL transforms before loading. |
| Because an OLAP model is pre-aggregated, summary queries run quickly. | Yes | Learn's analytical processing unit says so; modern semantic models (LP4) compute DAX aggregations at query time. |

Denormalize for speed; snapshots; ETL vs ELT; pre-aggregation is fast.

📘 Source: [Explore analytical data processing](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/6-analytical-processing)

</details>

## 69. `lp1m1-069`

Put Learn's common enterprise analytics architecture in order.

- Aggregate data into a semantic (OLAP) model
- Extract operational data into a data lake (ETL or ELT)
- Load data into tables in a lakehouse or warehouse
- Query to produce reports, visualizations and dashboards

<details><summary>💡 Hint</summary>

Data starts in operational systems, gets loaded and modelled, and ends in front of a business user.

</details>

<details><summary>✅ Answer</summary>

1. Extract operational data into a data lake (ETL or ELT)
2. Load data into tables in a lakehouse or warehouse
3. Aggregate data into a semantic (OLAP) model
4. Query to produce reports, visualizations and dashboards

Ingest → tables → semantic model → reports.

📘 Source: [Explore analytical data processing](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/6-analytical-processing)

</details>

## 70. `lp1m1-070`

A sales manager wants to see total sales by region, then drill down to city, then to an individual address. In Learn's analytical processing unit, which feature of an OLAP model makes this fast?

- **A.** It's pre-aggregated by hierarchy level
- **B.** Each query rescans the OLTP database
- **C.** Its data is kept as raw files
- **D.** Its data is stored as XML documents

<details><summary>💡 Hint</summary>

Drilling down is fast when the totals are ready before you ask.

</details>

<details><summary>✅ Answer</summary>

**A.** It's pre-aggregated by hierarchy level

- A: Correct. Aggregations across dimension levels enable fast drill up and down.
- B: Rescanning the live database would be slow and affect the app.
- C: Raw files need processing before they're summarized.
- D: XML isn't how semantic models speed up queries.

Pre-aggregation by hierarchy → fast drill-down.

📘 Source: [Explore analytical data processing](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/6-analytical-processing)

</details>

## 71. `lp1m1-071`

Match each analytics term to its meaning.

Choices: **ETL** · **ELT** · **Measure** · **Dimension**

- Transform data before loading it into the analytical store
- Load data first, then transform it in the lakehouse
- An aggregated numeric value, such as total revenue
- An axis of analysis, such as product or date

<details><summary>💡 Hint</summary>

Two terms are about the order of steps. The other two are a number and a way to group it.

</details>

<details><summary>✅ Answer</summary>

- Transform data before loading it into the analytical store → **ETL**. Extract, transform, load.
- Load data first, then transform it in the lakehouse → **ELT**. Extract, load, transform.
- An aggregated numeric value, such as total revenue → **Measure**. Measures come from fact tables.
- An axis of analysis, such as product or date → **Dimension**. Dimensions come from dimension tables.

ETL vs ELT; measures by dimensions.

📘 Source: [Explore analytical data processing](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/6-analytical-processing)

</details>

## 72. `lp1m1-072`

A company runs heavy year-over-year reports directly on its live order-taking database, and checkout slows down every morning. What does Learn's architecture suggest?

- **A.** Move the data into an analytical store, such as a lakehouse
- **B.** Store all of the orders as unstructured files
- **C.** Add more columns to the order tables for reporting
- **D.** Turn off ACID transactions while reports run

<details><summary>💡 Hint</summary>

Reports and checkouts compete for the same database. Where should heavy reading happen?

</details>

<details><summary>✅ Answer</summary>

**A.** Move the data into an analytical store, such as a lakehouse

- A: Correct. Analytics uses separate read-mostly stores fed from operational data.
- B: Unstructured files would make orders harder to process.
- C: More columns don't separate the workloads.
- D: ACID protects transaction integrity; turning it off is harmful.

Separate OLTP from analytics.

📘 Source: [Explore analytical data processing](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/6-analytical-processing)

</details>

## 73. `lp1m1-073`

Which statement best describes a data warehouse according to Learn?

- **A.** Relational, optimized for reads
- **B.** A graph of nodes and their links
- **C.** A folder of unprocessed image files
- **D.** Optimized for many small writes

<details><summary>✅ Answer</summary>

**A.** Relational, optimized for reads

- A: Correct. Warehouses store data relationally, optimized for queries that support reporting.
- B: Graphs are a NoSQL database type.
- C: Raw files belong in a data lake.
- D: Many small writes describe OLTP.

Warehouse = relational, read-optimized.

📘 Source: [Explore analytical data processing](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/6-analytical-processing)

</details>

## 74. `lp1m1-074`

A company wants one SaaS analytics platform with storage, data engineering, warehousing and reporting in a single workspace. Which Microsoft service fits?

- **A.** Microsoft Fabric
- **B.** Azure Table storage
- **C.** Microsoft Purview
- **D.** Azure Files

<details><summary>💡 Hint</summary>

SaaS, with storage, engineering, warehousing and reporting together. Governance and storage services cover only a part.

</details>

<details><summary>✅ Answer</summary>

**A.** Microsoft Fabric

- A: Correct. Fabric is a unified SaaS analytics platform bringing these together.
- B: Table storage is a NoSQL key-value store.
- C: Purview is for governance and compliance.
- D: Azure Files provides file shares.

All-in-one SaaS analytics → Microsoft Fabric.

📘 Source: [Explore analytical data processing](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/6-analytical-processing)

</details>

## 75. `lp1m1-075`

A data lake team keeps raw data exactly as it arrived from source systems, so it can reprocess it later. Which medallion layer is this?

- **A.** Gold
- **B.** Bronze
- **C.** Platinum
- **D.** Silver

<details><summary>💡 Hint</summary>

Raw data, exactly as it arrived, is the first layer.

</details>

<details><summary>✅ Answer</summary>

**B.** Bronze

- A: Gold holds aggregated, business-ready data.
- B: Correct. Bronze holds raw data ingested as-is.
- C: Platinum isn't a medallion layer.
- D: Silver holds cleansed, conformed data.

Raw, as-is → Bronze.

📘 Source: [Explore analytical data processing](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/6-analytical-processing)

</details>

## 76. `lp1m1-076`

A compliance team wants to discover, classify and protect data across all its sources. Which service does Learn describe?

- **A.** Microsoft Power BI
- **B.** Azure Databricks
- **C.** Microsoft Fabric
- **D.** Microsoft Purview

<details><summary>✅ Answer</summary>

**D.** Microsoft Purview

- A: Power BI is for visualization.
- B: Databricks is for data engineering and data science.
- C: Fabric is an analytics platform.
- D: Correct. Purview provides unified data security, governance and compliance.

Governance and classification → Purview.

📘 Source: [Explore analytical data processing](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/6-analytical-processing)

</details>

## 77. `lp1m1-077`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Azure Databricks uses Delta Lake as its default storage format. | ☐ |
| The Gold layer holds raw data with no transformations. | ☐ |
| Microsoft Fabric has no AI assistant. | ☐ |

<details><summary>💡 Hint</summary>

The last medallion layer is the most refined. Databricks and Delta Lake are closely linked.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Azure Databricks uses Delta Lake as its default storage format. | Yes | Learn says so. |
| The Gold layer holds raw data with no transformations. | No | That's Bronze. Gold is aggregated, business-ready data. |
| Microsoft Fabric has no AI assistant. | No | Learn says Fabric includes Copilot. |

Databricks → Delta Lake; Bronze raw; Fabric Copilot.

📘 Source: [Explore analytical data processing](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/6-analytical-processing)

</details>

## 78. `lp1m1-078`

A team removes duplicates and standardizes data types after ingesting raw data. Which medallion layer is the result?

- **A.** Gold
- **B.** Silver
- **C.** Semantic
- **D.** Bronze

<details><summary>💡 Hint</summary>

Cleaned and standardized, but not yet shaped for business reports.

</details>

<details><summary>✅ Answer</summary>

**B.** Silver

- A: Gold is aggregated and business-ready.
- B: Correct. Silver holds cleansed and conformed data.
- C: 'Semantic' isn't a medallion layer.
- D: Bronze is raw, untransformed data.

Cleansed and conformed → Silver.

📘 Source: [Explore analytical data processing](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/6-analytical-processing)

</details>

## 79. `lp1m1-079`

A data science team needs a cloud platform for large-scale data engineering and data science that uses Delta Lake by default. Which service fits?

- **A.** Azure Files
- **B.** Azure Table storage
- **C.** Azure Databricks
- **D.** Microsoft Purview

<details><summary>💡 Hint</summary>

Data engineering plus data science on Apache Spark, with Delta Lake by default.

</details>

<details><summary>✅ Answer</summary>

**C.** Azure Databricks

- A: Azure Files is file shares.
- B: Table storage is a key-value store.
- C: Correct. Azure Databricks is built for large-scale data engineering and data science with Delta Lake.
- D: Purview is governance.

Large-scale engineering + data science + Delta Lake → Azure Databricks.

📘 Source: [Explore analytical data processing](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/6-analytical-processing)

</details>

## 80. `lp1m1-080`

Order the medallion layers as data flows through a lakehouse.

- Bronze
- Gold
- Silver

<details><summary>💡 Hint</summary>

The layers are named after medals, from least to most valuable.

</details>

<details><summary>✅ Answer</summary>

1. Bronze
2. Silver
3. Gold

Raw → cleansed → business-ready.

📘 Source: [Explore analytical data processing](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/6-analytical-processing)

</details>

## 81. `lp1m1-081`

Match each description to the medallion layer.

Choices: **Bronze** · **Silver** · **Gold**

- Monthly revenue by region, ready for a report
- Clickstream events exactly as received from the website
- Customer records with duplicates removed and dates standardized

<details><summary>✅ Answer</summary>

- Monthly revenue by region, ready for a report → **Gold**. Aggregated, business-ready → Gold.
- Clickstream events exactly as received from the website → **Bronze**. Raw as-is → Bronze.
- Customer records with duplicates removed and dates standardized → **Silver**. Cleansed and conformed → Silver.

Bronze raw; Silver clean; Gold business-ready.

📘 Source: [Explore analytical data processing](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/6-analytical-processing)

</details>

## 82. `lp1m1-082`

Business rules for a report change, and the team must rebuild clean tables from the original records. Why does the medallion pattern help?

- **A.** Silver deletes the source data after use
- **B.** They can reprocess from Bronze
- **C.** Gold keeps every raw record unchanged
- **D.** Purview rewrites the tables automatically

<details><summary>✅ Answer</summary>

**B.** They can reprocess from Bronze

- A: Silver doesn't delete source data.
- B: Correct. Learn: you can always reprocess data from the original Bronze records.
- C: Gold is aggregated, not raw.
- D: Purview governs data; it doesn't rebuild tables.

Bronze preserves originals for reprocessing.

📘 Source: [Explore analytical data processing](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/6-analytical-processing)

</details>

## 83. `lp1m1-083`

Match each need to the service Learn describes.

Choices: **Microsoft Fabric** · **Azure Databricks** · **Microsoft Purview**

- SaaS platform with storage, engineering, warehousing and reporting in one workspace
- Large-scale data engineering and data science on Delta Lake
- Discover, classify, protect and manage data across sources
- AI assistance called Genie Code

<details><summary>💡 Hint</summary>

One is an all-in-one SaaS, one is a Spark platform and one governs data.

</details>

<details><summary>✅ Answer</summary>

- SaaS platform with storage, engineering, warehousing and reporting in one workspace → **Microsoft Fabric**. That's Fabric.
- Large-scale data engineering and data science on Delta Lake → **Azure Databricks**. That's Databricks.
- Discover, classify, protect and manage data across sources → **Microsoft Purview**. That's Purview.
- AI assistance called Genie Code → **Azure Databricks**. Learn says Databricks includes Genie Code.

Fabric = SaaS all-in-one; Databricks = engineering/science; Purview = governance.

📘 Source: [Explore analytical data processing](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/6-analytical-processing)

</details>

## 84. `lp1m1-084`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| The medallion architecture creates clear quality boundaries at each layer. | ☐ |
| Microsoft Purview is mainly a reporting tool for dashboards. | ☐ |
| Silver data has had duplicates removed and data types standardized. | ☐ |
| Microsoft Fabric is an infrastructure as a service (IaaS) offering. | ☐ |

<details><summary>💡 Hint</summary>

Check each product's category: SaaS or IaaS, governance or reporting?

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| The medallion architecture creates clear quality boundaries at each layer. | Yes | Learn gives this as a reason teams use it. |
| Microsoft Purview is mainly a reporting tool for dashboards. | No | Purview is for data security, governance and compliance. |
| Silver data has had duplicates removed and data types standardized. | Yes | That's the Silver layer. |
| Microsoft Fabric is an infrastructure as a service (IaaS) offering. | No | Learn describes Fabric as software as a service (SaaS). |

Quality boundaries; Purview governs; Silver is clean; Fabric is SaaS.

📘 Source: [Explore analytical data processing](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/6-analytical-processing)

</details>

## 85. `lp1m1-085`

A team chooses between Fabric and Databricks. Which TWO statements match Learn? (Select two.)

- **A.** Fabric requires you to manage its servers
- **B.** Delta Lake adds a transaction log to Parquet
- **C.** Databricks stores its data as CSV files
- **D.** Both platforms include AI assistants

<details><summary>✅ Answer</summary>

**B.** Delta Lake adds a transaction log to Parquet  
**D.** Both platforms include AI assistants

- A: Fabric is SaaS, so you don't manage servers.
- B: Correct. Delta Lake is Parquet plus a transaction log.
- C: Databricks uses Delta Lake as its default format.
- D: Correct. Fabric includes Copilot, and Databricks includes features such as Genie Code.

Both have AI assistants; Delta Lake = Parquet + log.

📘 Source: [Explore analytical data processing](https://learn.microsoft.com/en-us/training/modules/explore-core-data-concepts/6-analytical-processing)

</details>

---

Part of **DP-900 Prep**, a free course by Aryan Tripathi · [aryantripathi.dev/dp-900](https://aryantripathi.dev/dp-900) · Practice questions written from the public Microsoft Learn course DP-900T00. Not real exam questions. Not affiliated with Microsoft.
