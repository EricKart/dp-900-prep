# Practice: LP4 · M3 Explore fundamentals of data visualization

> 45 questions · try each one before opening the hint, then the answer · [lesson](../content/lessons/lp4m3.md) · [interactive version](https://aryantripathi.dev/dp-900/lp-4/explore-fundamentals-data-visualization)

## 1. `lp4m3-001`

An analyst wants to import data from several sources, build a model and design interactive reports on their Windows PC. Which tool fits?

- **A.** Power BI Desktop
- **B.** The Power BI phone app
- **C.** Azure Files
- **D.** Azure Data Explorer

<details><summary>💡 Hint</summary>

Importing, modelling and designing on Windows needs the full authoring tool.

</details>

<details><summary>✅ Answer</summary>

**A.** Power BI Desktop

- A: Correct. Power BI Desktop is the Windows app for importing data, modeling and building reports.
- B: The phone app is for consuming reports.
- C: Azure Files provides file shares.
- D: Data Explorer queries logs and telemetry.

Build models and reports → Power BI Desktop.

📘 Source: [Describe Power BI tools and workflow](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-data-visualization/2-power-bi)

</details>

## 2. `lp4m3-002`

After building a report, an analyst wants to share it, schedule data refreshes and let business users open it in a browser. Where should it be published?

- **A.** Azure Table Storage
- **B.** Power BI Desktop
- **C.** The Power BI service
- **D.** An Excel file on a laptop

<details><summary>✅ Answer</summary>

**C.** The Power BI service

- A: Table Storage is a NoSQL store.
- B: Desktop is where you build reports, not where users consume them.
- C: Correct. The Power BI service is the cloud service for publishing, sharing and scheduled refresh.
- D: A laptop file can't schedule refreshes or share securely.

Publish, share, refresh → Power BI service.

📘 Source: [Describe Power BI tools and workflow](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-data-visualization/2-power-bi)

</details>

## 3. `lp4m3-003`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Power BI is a core workload of Microsoft Fabric. | ☐ |
| Business users can view Power BI reports on mobile devices with the Power BI phone app. | ☐ |
| Power BI Desktop is a web app, not a Windows application. | ☐ |

<details><summary>💡 Hint</summary>

One tool is installed on Windows and another is the web service. Check which is which.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Power BI is a core workload of Microsoft Fabric. | Yes | Learn says so. |
| Business users can view Power BI reports on mobile devices with the Power BI phone app. | Yes | Learn says so. |
| Power BI Desktop is a web app, not a Windows application. | No | Power BI Desktop is a Microsoft Windows application. |

Fabric workload; phone app; Desktop is a Windows app.

📘 Source: [Describe Power BI tools and workflow](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-data-visualization/2-power-bi)

</details>

## 4. `lp4m3-004`

A sales team wants related reports grouped into one easy-to-use location in the Power BI service. What can the analyst create?

- **A.** A stored procedure
- **B.** A partition key
- **C.** A Delta table
- **D.** A Power BI app

<details><summary>💡 Hint</summary>

It's a package of related reports in the service, and the name is a common word for software.

</details>

<details><summary>✅ Answer</summary>

**D.** A Power BI app

- A: Stored procedures are database code.
- B: Partition keys organize NoSQL data.
- C: Delta tables store data.
- D: Correct. In the service, you can define dashboards and apps that combine related reports in one place.

Bundle related reports → an app (or dashboard).

📘 Source: [Describe Power BI tools and workflow](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-data-visualization/2-power-bi)

</details>

## 5. `lp4m3-005`

An analyst edits a report in the Power BI service in a browser but finds some modeling features missing. Why?

- **A.** The service can't open reports at all
- **B.** Reports are edited on a phone instead
- **C.** Desktop and the service have identical features
- **D.** Browser modeling is more limited than Desktop

<details><summary>💡 Hint</summary>

Both tools can edit reports. Which one has the full set of modelling features?

</details>

<details><summary>✅ Answer</summary>

**D.** Browser modeling is more limited than Desktop

- A: The service opens and shares reports.
- B: Phones are for consuming reports.
- C: Learn says the service's editing is more limited.
- D: Correct. You can do some basic modeling and editing in the service, but it's limited compared to Desktop.

Full modeling → Desktop; the service has limited editing.

📘 Source: [Describe Power BI tools and workflow](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-data-visualization/2-power-bi)

</details>

## 6. `lp4m3-006`

A company wants to use Copilot in Power BI. What capacity does Learn say the workspace needs?

- **A.** A Cosmos DB serverless account
- **B.** An Azure SQL Database free tier
- **C.** Any free Power BI account at all
- **D.** F2+, P1+ or a Fabric Copilot capacity

<details><summary>💡 Hint</summary>

Copilot needs paid capacity, so free accounts are out. Look for the minimum sizes.

</details>

<details><summary>✅ Answer</summary>

**D.** F2+, P1+ or a Fabric Copilot capacity

- A: Cosmos DB isn't a Power BI capacity.
- B: SQL Database isn't a Power BI capacity.
- C: Copilot needs paid capacity.
- D: Correct. Copilot requires F2 or higher, P1 or higher, or a Fabric Copilot capacity.

Copilot → F2+, P1+ or Fabric Copilot capacity.

📘 Source: [Describe Power BI tools and workflow](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-data-visualization/2-power-bi)

</details>

## 7. `lp4m3-007`

Which TWO things can Copilot in Power BI do, according to Learn? (Select two.)

- **A.** Store reports in Azure Table Storage
- **B.** Replace Power BI Desktop's Windows installer
- **C.** Summarize what a report shows in plain language
- **D.** Write DAX from a natural-language description

<details><summary>💡 Hint</summary>

One use reads a report for you, the other writes a formula for you.

</details>

<details><summary>✅ Answer</summary>

**C.** Summarize what a report shows in plain language  
**D.** Write DAX from a natural-language description

- A: Reports aren't stored in Table Storage.
- B: Copilot doesn't replace installers.
- C: Correct. Copilot can summarize a report.
- D: Correct. Copilot writes DAX queries and refines measures.

Copilot: summarize reports, create pages, write DAX.

📘 Source: [Describe Power BI tools and workflow](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-data-visualization/2-power-bi)

</details>

## 8. `lp4m3-008`

An analyst has no Copilot license but wants a text summary that updates as report data changes. What does Learn say is available?

- **A.** Nothing at all without Copilot
- **B.** A Gremlin graph traversal query
- **C.** The custom smart narrative
- **D.** Exporting the data to Notepad

<details><summary>✅ Answer</summary>

**C.** The custom smart narrative

- A: The Narrative visual is available without Copilot.
- B: Gremlin is a graph language.
- C: Correct. The custom smart narrative works without a Copilot license; its Copilot mode needs one.
- D: Notepad doesn't summarize data.

No Copilot license → custom smart narrative still works.

📘 Source: [Describe Power BI tools and workflow](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-data-visualization/2-power-bi)

</details>

## 9. `lp4m3-009`

Match each task to the Power BI tool.

Choices: **Power BI Desktop** · **Power BI service** · **Power BI phone app**

- Combine data from several sources into a model
- Schedule data refreshes for published reports
- Check a dashboard while travelling
- Share reports with other users

<details><summary>💡 Hint</summary>

Create on a PC, share and collaborate on the web, or check on the go?

</details>

<details><summary>✅ Answer</summary>

- Combine data from several sources into a model → **Power BI Desktop**. Desktop is where you build models.
- Schedule data refreshes for published reports → **Power BI service**. The service schedules refreshes.
- Check a dashboard while travelling → **Power BI phone app**. The phone app is for mobile consumption.
- Share reports with other users → **Power BI service**. Sharing happens in the service.

Desktop builds; service shares and refreshes; phone app consumes.

📘 Source: [Describe Power BI tools and workflow](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-data-visualization/2-power-bi)

</details>

## 10. `lp4m3-010`

A Fabric semantic model uses Direct Lake. New data arrives in the Delta tables. What lightweight refresh updates the model to reference the latest data?

- **A.** Lifecycle management
- **B.** Archive rehydration
- **C.** Framing (lightweight refresh)
- **D.** A full import refresh of all data

<details><summary>✅ Answer</summary>

**C.** Framing (lightweight refresh)

- A: Lifecycle management tiers blobs.
- B: Rehydration brings archived blobs online.
- C: Correct. Learn calls the lightweight refresh for Direct Lake 'framing'.
- D: Direct Lake doesn't copy data into the model.

Direct Lake refresh → framing.

📘 Source: [Describe Power BI tools and workflow](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-data-visualization/2-power-bi)

</details>

## 11. `lp4m3-011`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| In Fabric, analysts can create and update reports entirely in the browser. | ☐ |
| Direct Lake copies the data into the semantic model before querying it. | ☐ |
| Copilot in Power BI is available in the phone app and nowhere else. | ☐ |
| Power BI content in Fabric is backed by the same OneLake storage layer. | ☐ |

<details><summary>💡 Hint</summary>

Direct Lake avoids copies. Copilot isn't limited to one device.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| In Fabric, analysts can create and update reports entirely in the browser. | Yes | Learn lists web-based report editing. |
| Direct Lake copies the data into the semantic model before querying it. | No | Direct Lake loads Delta tables into memory without copying data into the model. |
| Copilot in Power BI is available in the phone app and nowhere else. | No | Copilot is available in both Power BI Desktop and the Power BI service. |
| Power BI content in Fabric is backed by the same OneLake storage layer. | Yes | Learn says so. |

Web editing; Direct Lake avoids copies; Copilot everywhere; OneLake underneath.

📘 Source: [Describe Power BI tools and workflow](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-data-visualization/2-power-bi)

</details>

## 12. `lp4m3-012`

Put the typical Power BI workflow in order.

- Combine and organize data in a model
- Create reports with interactive visuals
- Import data from sources in Power BI Desktop
- Publish to the Power BI service and share

<details><summary>✅ Answer</summary>

1. Import data from sources in Power BI Desktop
2. Combine and organize data in a model
3. Create reports with interactive visuals
4. Publish to the Power BI service and share

Import → model → report → publish and share.

📘 Source: [Describe Power BI tools and workflow](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-data-visualization/2-power-bi)

</details>

## 13. `lp4m3-013`

Match each Fabric capability to what it gives Power BI users.

Choices: **Workspaces** · **Semantic models** · **Direct Lake** · **Web-based report editing**

- Teams collaborate on reports and models in a browser
- Measures, relationships and hierarchies shared across reports
- In-memory speed over Delta tables in OneLake without copying
- Create reports without installing Power BI Desktop

<details><summary>✅ Answer</summary>

- Teams collaborate on reports and models in a browser → **Workspaces**. Workspaces are shared environments.
- Measures, relationships and hierarchies shared across reports → **Semantic models**. Semantic models are reusable.
- In-memory speed over Delta tables in OneLake without copying → **Direct Lake**. That's Direct Lake.
- Create reports without installing Power BI Desktop → **Web-based report editing**. Web-based editing.

Fabric adds collaboration, reuse, Direct Lake and browser editing.

📘 Source: [Describe Power BI tools and workflow](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-data-visualization/2-power-bi)

</details>

## 14. `lp4m3-014`

An enterprise needs complex data modeling, interactive reporting and secure sharing. Why does Learn suggest Power BI rather than Excel charts alone? (Select two.)

- **A.** Excel can't draw any charts
- **B.** Power BI requires no data model at all
- **C.** It supports secure sharing via the service
- **D.** It's an integrated enterprise solution

<details><summary>💡 Hint</summary>

Excel can draw charts. What do large organizations need on top of that?

</details>

<details><summary>✅ Answer</summary>

**C.** It supports secure sharing via the service  
**D.** It's an integrated enterprise solution

- A: Excel does have chart support.
- B: Power BI reports are built on models.
- C: Correct. The service supports sharing and scheduled refresh.
- D: Correct. Enterprise analytics often needs an integrated solution like Power BI.

Enterprise needs → integrated modeling, reporting, sharing.

📘 Source: [Describe Power BI tools and workflow](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-data-visualization/2-power-bi)

</details>

## 15. `lp4m3-015`

A team on a free Power BI account tries to have Copilot create report pages and gets an error. What is the most likely fix?

- **A.** Convert all of the data to CSV
- **B.** Reinstall the Power BI phone app
- **C.** Turn off the report's semantic model
- **D.** Move to F2+, P1+ or Copilot capacity

<details><summary>💡 Hint</summary>

The account is free. What does Copilot require from the workspace?

</details>

<details><summary>✅ Answer</summary>

**D.** Move to F2+, P1+ or Copilot capacity

- A: File format doesn't enable Copilot.
- B: The phone app doesn't enable Copilot.
- C: Models are needed for reports.
- D: Correct. Copilot requires a workspace on a qualifying paid capacity.

Copilot needs qualifying capacity.

📘 Source: [Describe Power BI tools and workflow](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-data-visualization/2-power-bi)

</details>

## 16. `lp4m3-016`

In a sales model, which item is a measure?

- **A.** Month
- **B.** Customer
- **C.** Revenue
- **D.** Product

<details><summary>💡 Hint</summary>

Which item is a number you would add up?

</details>

<details><summary>✅ Answer</summary>

**C.** Revenue

- A: Month is part of the Time dimension.
- B: Customer is a dimension.
- C: Correct. Measures are the numeric values you analyze, such as revenue.
- D: Product is a dimension.

Numbers you aggregate → measures.

📘 Source: [Describe core concepts of data modeling](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-data-visualization/3-data-modeling)

</details>

## 17. `lp4m3-017`

An analyst wants to see total revenue broken down by customer. In model terms, what is 'customer'?

- **A.** A fact row
- **B.** A dimension
- **C.** A DAX error
- **D.** A measure

<details><summary>💡 Hint</summary>

Revenue is the number. "By customer" tells you how to group it.

</details>

<details><summary>✅ Answer</summary>

**B.** A dimension

- A: Fact rows store events with measures.
- B: Correct. Dimensions are the entities you aggregate measures by.
- C: It isn't an error.
- D: Revenue is the measure.

Aggregate by → dimension.

📘 Source: [Describe core concepts of data modeling](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-data-visualization/3-data-modeling)

</details>

## 18. `lp4m3-018`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Fact tables store the numeric measures you want to analyze. | ☐ |
| Most analytical models include a Time dimension. | ☐ |
| Each row in a dimension table represents a sales transaction. | ☐ |

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Fact tables store the numeric measures you want to analyze. | Yes | Learn says so. |
| Most analytical models include a Time dimension. | Yes | Learn says so. |
| Each row in a dimension table represents a sales transaction. | No | Transactions are fact rows; dimension rows are entities with a unique key. |

Facts hold measures; Time is common; dimensions are entities.

📘 Source: [Describe core concepts of data modeling](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-data-visualization/3-data-modeling)

</details>

## 19. `lp4m3-019`

Where in Power BI Desktop do you create relationships between fact and dimension tables and define hierarchies?

- **A.** Model view in Desktop
- **B.** Azure Data Factory
- **C.** Report view on a phone
- **D.** The Power BI phone app

<details><summary>💡 Hint</summary>

One of the views in the desktop tool is made for relationships between tables.

</details>

<details><summary>✅ Answer</summary>

**A.** Model view in Desktop

- A: Correct. Model view is used to create relationships, define hierarchies and set data types.
- B: Data Factory builds pipelines.
- C: Relationships aren't built on a phone.
- D: The phone app is for consuming reports.

Relationships and hierarchies → Model view.

📘 Source: [Describe core concepts of data modeling](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-data-visualization/3-data-modeling)

</details>

## 20. `lp4m3-020`

A sales table relates to Product, Customer and Date tables. What is this design called?

- **A.** A star schema
- **B.** A medallion layer
- **C.** A key-value store
- **D.** A graph

<details><summary>💡 Hint</summary>

Sales in the middle, with the descriptive tables directly around it.

</details>

<details><summary>✅ Answer</summary>

**A.** A star schema

- A: Correct. A fact table related to dimension tables is a star schema.
- B: Medallion layers are lakehouse quality stages.
- C: Key-value stores don't relate facts and dimensions.
- D: Graphs store nodes and edges.

Facts + dimensions → star schema.

📘 Source: [Describe core concepts of data modeling](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-data-visualization/3-data-modeling)

</details>

## 21. `lp4m3-021`

A Product dimension links to a separate Category table. What does this make the schema?

- **A.** A snowflake schema
- **B.** A partition
- **C.** A flat file
- **D.** A kappa architecture

<details><summary>💡 Hint</summary>

The dimension now links to another dimension. How does the star change?

</details>

<details><summary>✅ Answer</summary>

**A.** A snowflake schema

- A: Correct. Dimensions linked to further detail tables form a snowflake schema.
- B: Partitions are a NoSQL storage concept.
- C: A flat file has no relationships.
- D: Kappa is a streaming architecture.

Dimension → detail table → snowflake.

📘 Source: [Describe core concepts of data modeling](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-data-visualization/3-data-modeling)

</details>

## 22. `lp4m3-022`

When data is imported into a semantic model (Import mode), how does Power BI store it?

- **A.** In memory, columnar (VertiPaq)
- **B.** As page blobs on a VM disk
- **C.** As rows in Azure Table Storage
- **D.** As XML files in Azure Files

<details><summary>✅ Answer</summary>

**A.** In memory, columnar (VertiPaq)

- A: Correct. Import mode uses the in-memory columnar VertiPaq engine.
- B: Page blobs back VM disks.
- C: Table Storage is a NoSQL store.
- D: Azure Files holds file shares.

Import mode → VertiPaq, in-memory, columnar.

📘 Source: [Describe core concepts of data modeling](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-data-visualization/3-data-modeling)

</details>

## 23. `lp4m3-023`

A manager views total sales by year, then drills down to months. What lets the report move between these levels?

- **A.** A foreign key constraint
- **B.** An attribute hierarchy
- **C.** A lifecycle policy
- **D.** A stored procedure

<details><summary>💡 Hint</summary>

Year, then month, then day: what do you call levels like these?

</details>

<details><summary>✅ Answer</summary>

**B.** An attribute hierarchy

- A: Foreign keys link tables but don't define drill levels.
- B: Correct. Hierarchies let you drill up or down through levels of a dimension.
- C: Lifecycle policies tier blobs.
- D: Stored procedures run SQL.

Year → month drill-down → hierarchy.

📘 Source: [Describe core concepts of data modeling](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-data-visualization/3-data-modeling)

</details>

## 24. `lp4m3-024`

Match each example to its model concept.

Choices: **Measure** · **Dimension** · **Hierarchy** · **Fact row**

- Quantity sold
- Customer
- Category → Product
- One sale on 3 March of two units

<details><summary>💡 Hint</summary>

A number, a way to group, levels, or a single recorded event?

</details>

<details><summary>✅ Answer</summary>

- Quantity sold → **Measure**. A numeric value to analyze.
- Customer → **Dimension**. An entity to aggregate by.
- Category → Product → **Hierarchy**. Levels you drill through.
- One sale on 3 March of two units → **Fact row**. A recorded event in the fact table.

Measures, dimensions, hierarchies, fact rows.

📘 Source: [Describe core concepts of data modeling](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-data-visualization/3-data-modeling)

</details>

## 25. `lp4m3-025`

A modeler sets up a Date table. Which TWO things does Learn say happen in Model view? (Select two.)

- **A.** Publish reports to the phone app
- **B.** Set data types and display formats
- **C.** Define hierarchies, such as days into months
- **D.** Schedule refreshes in the service

<details><summary>💡 Hint</summary>

Two tasks shape the model itself. Publishing and refreshing happen elsewhere.

</details>

<details><summary>✅ Answer</summary>

**B.** Set data types and display formats  
**C.** Define hierarchies, such as days into months

- A: Publishing happens in the service.
- B: Correct. Data types and display formats are set there.
- C: Correct. Model view is where you define hierarchies.
- D: Refresh schedules are set in the service.

Model view: relationships, hierarchies, data types, formats.

📘 Source: [Describe core concepts of data modeling](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-data-visualization/3-data-modeling)

</details>

## 26. `lp4m3-026`

A team's data is already in Delta tables in OneLake. They want in-memory performance without copying data into the model. Which storage mode fits?

- **A.** Direct Lake
- **B.** CSV export
- **C.** Import mode
- **D.** Archive tier

<details><summary>✅ Answer</summary>

**A.** Direct Lake

- A: Correct. Direct Lake loads Delta tables into memory without copying the data into the model.
- B: CSV exports are copies.
- C: Import copies data into the model.
- D: Archive is a blob tier.

OneLake data, no copy, in-memory speed → Direct Lake.

📘 Source: [Describe core concepts of data modeling](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-data-visualization/3-data-modeling)

</details>

## 27. `lp4m3-027`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| In a semantic model, aggregations at each hierarchy level are computed at query time. | ☐ |
| Dimension table rows don't need a key value. | ☐ |
| A star schema requires dimension tables to link to further detail tables. | ☐ |
| Import mode stores data in a row-based on-disk format. | ☐ |

<details><summary>💡 Hint</summary>

Import mode uses compressed columns. Every dimension row needs something unique.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| In a semantic model, aggregations at each hierarchy level are computed at query time. | Yes | Learn says so. |
| Dimension table rows don't need a key value. | No | Each dimension row has a unique key value. |
| A star schema requires dimension tables to link to further detail tables. | No | That describes a snowflake schema. |
| Import mode stores data in a row-based on-disk format. | No | Import uses an in-memory columnar store (VertiPaq). |

Query-time aggregation; unique keys; star vs snowflake; VertiPaq is columnar.

📘 Source: [Describe core concepts of data modeling](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-data-visualization/3-data-modeling)

</details>

## 28. `lp4m3-028`

Match each modeling need to the right choice.

Choices: **Import mode** · **Direct Lake** · **Snowflake schema** · **Time dimension**

- Data from many sources stored in the model's in-memory engine
- Query Delta tables in OneLake without a copy
- Represent Category above Product with its own table
- Aggregate measures by month and year

<details><summary>💡 Hint</summary>

Fast in-memory copy, reading the lake directly, split dimensions, or dates?

</details>

<details><summary>✅ Answer</summary>

- Data from many sources stored in the model's in-memory engine → **Import mode**. Import loads data into VertiPaq.
- Query Delta tables in OneLake without a copy → **Direct Lake**. Direct Lake.
- Represent Category above Product with its own table → **Snowflake schema**. Snowflake adds detail tables.
- Aggregate measures by month and year → **Time dimension**. Most models include a Time dimension.

Storage mode, schema shape and dimensions.

📘 Source: [Describe core concepts of data modeling](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-data-visualization/3-data-modeling)

</details>

## 29. `lp4m3-029`

An analyst wants total items sold by product per month. Which combination of model elements does this use?

- **A.** A Time hierarchy with no measures at all
- **B.** Two fact tables joined with no dimensions
- **C.** Quantity by Product and Time dimensions
- **D.** A Product measure aggregated by Quantity

<details><summary>💡 Hint</summary>

Find the number first, then the two ways it's grouped.

</details>

<details><summary>✅ Answer</summary>

**C.** Quantity by Product and Time dimensions

- A: You need a measure to aggregate.
- B: Dimensions are needed to slice the measure.
- C: Correct. Measures are aggregated across one or more dimensions, such as product and month.
- D: Product is a dimension, not a measure.

Measure (quantity) × dimensions (product, time).

📘 Source: [Describe core concepts of data modeling](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-data-visualization/3-data-modeling)

</details>

## 30. `lp4m3-030`

Which TWO statements about semantic models are true according to Learn? (Select two.)

- **A.** They're built from related tables
- **B.** They define measures and dimensions
- **C.** They can't include a Time dimension
- **D.** They store unstructured images alone

<details><summary>✅ Answer</summary>

**A.** They're built from related tables  
**B.** They define measures and dimensions

- A: Correct. A model is built from related tables.
- B: Correct. Models define measures and dimensions.
- C: Most models include a Time dimension.
- D: Models structure data for analysis, not images.

Related tables + measures + dimensions.

📘 Source: [Describe core concepts of data modeling](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-data-visualization/3-data-modeling)

</details>

## 31. `lp4m3-031`

A manager wants to see how monthly revenue has changed over the last two years. Which visual fits best?

- **A.** Filled map
- **B.** Card
- **C.** Line chart
- **D.** Pie chart

<details><summary>💡 Hint</summary>

Change over time, with many points in a row.

</details>

<details><summary>✅ Answer</summary>

**C.** Line chart

- A: Maps compare geographic areas.
- B: A card shows one figure.
- C: Correct. Line charts are useful for trends, often over time.
- D: Pie charts show proportions of a total.

Trend over time → line chart.

📘 Source: [Describe considerations for data visualization](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-data-visualization/4-data-visualizations)

</details>

## 32. `lp4m3-032`

A report must compare total sales for each of 8 product categories. Which visual does Learn suggest?

- **A.** Bar or column chart
- **B.** Map
- **C.** Scatter plot
- **D.** Line chart of one value

<details><summary>💡 Hint</summary>

Eight categories to compare by size.

</details>

<details><summary>✅ Answer</summary>

**A.** Bar or column chart

- A: Correct. Bar and column charts compare numeric values for discrete categories.
- B: Maps compare locations.
- C: Scatter plots compare two measures.
- D: A single-value line doesn't compare categories.

Compare categories → bar/column chart.

📘 Source: [Describe considerations for data visualization](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-data-visualization/4-data-visualizations)

</details>

## 33. `lp4m3-033`

An executive dashboard needs to show a single important figure: total revenue this year. What does Learn suggest?

- **A.** A card
- **B.** A decomposition tree
- **C.** A scatter plot
- **D.** A map

<details><summary>✅ Answer</summary>

**A.** A card

- A: Correct. Cards are a useful way to show important single figures or metrics.
- B: Decomposition trees drill into contributors.
- C: Scatter plots compare two measures.
- D: Maps show locations.

One key figure → card.

📘 Source: [Describe considerations for data visualization](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-data-visualization/4-data-visualizations)

</details>

## 34. `lp4m3-034`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Pie charts compare categorized values as proportions of a total. | ☐ |
| Maps are useful for comparing values across geographic areas. | ☐ |
| Power BI's built-in visuals can't be extended. | ☐ |

<details><summary>💡 Hint</summary>

More visuals can be added to the built-in ones.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Pie charts compare categorized values as proportions of a total. | Yes | Learn says so. |
| Maps are useful for comparing values across geographic areas. | Yes | Learn says so. |
| Power BI's built-in visuals can't be extended. | No | They can be extended with custom and third-party visuals. |

Pie = proportions; maps = places; visuals are extensible.

📘 Source: [Describe considerations for data visualization](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-data-visualization/4-data-visualizations)

</details>

## 35. `lp4m3-035`

A user clicks 'Seattle' in a column chart, and every other visual in the report updates to show Seattle. What Power BI feature is this?

- **A.** A stored procedure
- **B.** Report interactivity
- **C.** Archive rehydration
- **D.** A scheduled refresh

<details><summary>💡 Hint</summary>

One click changes all the visuals because they're linked.

</details>

<details><summary>✅ Answer</summary>

**B.** Report interactivity

- A: Stored procedures run SQL.
- B: Correct. Related visuals are linked; selecting a category filters and highlights others.
- C: Rehydration is a blob storage process.
- D: Refresh updates data on a schedule.

Click one visual, others filter → interactivity.

📘 Source: [Describe considerations for data visualization](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-data-visualization/4-data-visualizations)

</details>

## 36. `lp4m3-036`

A data scientist wants to see whether advertising spend and sales revenue are correlated. Which visual fits?

- **A.** Card
- **B.** Table of text
- **C.** Pie chart
- **D.** Scatter plot

<details><summary>💡 Hint</summary>

Two numeric values, and the question is whether they move together.

</details>

<details><summary>✅ Answer</summary>

**D.** Scatter plot

- A: Cards show one figure.
- B: Tables list values without showing correlation.
- C: Pie charts show proportions.
- D: Correct. Scatter plots compare two numeric measures to find a relationship or correlation.

Two measures, relationship → scatter plot.

📘 Source: [Describe considerations for data visualization](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-data-visualization/4-data-visualizations)

</details>

## 37. `lp4m3-037`

An analyst wants Power BI to identify which factors most strongly drive customer churn and show the result interactively. Which AI visual fits?

- **A.** Map
- **B.** Key influencers
- **C.** Decomposition tree
- **D.** Pie chart

<details><summary>💡 Hint</summary>

They want to know which factors matter most. Which visual's name says that?

</details>

<details><summary>✅ Answer</summary>

**B.** Key influencers

- A: Maps show locations.
- B: Correct. Key influencers identify which factors most strongly drive a selected metric.
- C: The decomposition tree drills across dimensions to see contributions.
- D: Pie charts show proportions.

What drives a metric → key influencers.

📘 Source: [Describe considerations for data visualization](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-data-visualization/4-data-visualizations)

</details>

## 38. `lp4m3-038`

A report uses the Q&A visual. What does Learn say about it?

- **A.** It replaces Copilot in 2027
- **B.** It's retiring in February 2027
- **C.** It's the newest visual and recommended
- **D.** It works on maps and nothing else

<details><summary>💡 Hint</summary>

Check whether this visual has a long future in Power BI.

</details>

<details><summary>✅ Answer</summary>

**B.** It's retiring in February 2027

- A: It's the other way around.
- B: Correct. Copilot is the recommended replacement for the Q&A visual, retiring February 2027.
- C: The Q&A visual is being retired.
- D: Q&A isn't a map visual.

Q&A visual → retiring Feb 2027 → use Copilot.

📘 Source: [Describe considerations for data visualization](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-data-visualization/4-data-visualizations)

</details>

## 39. `lp4m3-039`

Match each question to the visual Learn suggests.

Choices: **Line chart** · **Pie chart** · **Scatter plot** · **Map** · **Bar chart**

- How have sales trended month by month?
- What share of total sales does each region contribute?
- Is there a relationship between price and units sold?
- Which states have the highest sales?
- Which of five products sold the most?

<details><summary>✅ Answer</summary>

- How have sales trended month by month? → **Line chart**. Trends over time → line.
- What share of total sales does each region contribute? → **Pie chart**. Proportions of a total → pie.
- Is there a relationship between price and units sold? → **Scatter plot**. Two measures → scatter.
- Which states have the highest sales? → **Map**. Geography → map.
- Which of five products sold the most? → **Bar chart**. Compare categories → bar.

Match the visual to the question.

📘 Source: [Describe considerations for data visualization](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-data-visualization/4-data-visualizations)

</details>

## 40. `lp4m3-040`

Which TWO AI-powered visualization features does Learn list for Power BI? (Select two.)

- **A.** Decomposition tree
- **B.** Gremlin traversals
- **C.** Stored procedures
- **D.** Smart narratives

<details><summary>💡 Hint</summary>

One writes text about the data. The other lets you break a number down step by step.

</details>

<details><summary>✅ Answer</summary>

**A.** Decomposition tree  
**D.** Smart narratives

- A: Correct. The decomposition tree drills across dimensions.
- B: Gremlin is a graph query language.
- C: Stored procedures are database code.
- D: Correct. Smart narratives write summaries that update as data changes.

AI visuals: smart narratives, Copilot, key influencers, decomposition tree.

📘 Source: [Describe considerations for data visualization](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-data-visualization/4-data-visualizations)

</details>

## 41. `lp4m3-041`

A finance lead wants to drill into total costs interactively, splitting by department, then supplier, then month, to see what contributes most. Which visual fits?

- **A.** Key influencers
- **B.** Pie chart
- **C.** KPI card
- **D.** Decomposition tree

<details><summary>✅ Answer</summary>

**D.** Decomposition tree

- A: Key influencers rank drivers of a metric, not a chosen drill path.
- B: Pie charts show proportions at one level.
- C: A card shows one number.
- D: Correct. The decomposition tree enables interactive drill-down across multiple dimensions.

Drill across dimensions to see contributors → decomposition tree.

📘 Source: [Describe considerations for data visualization](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-data-visualization/4-data-visualizations)

</details>

## 42. `lp4m3-042`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Line charts can also compare categorized values. | ☐ |
| Tables are useful when many related values must be displayed. | ☐ |
| Selecting a category in one visual has no effect on other visuals in a Power BI report. | ☐ |
| Smart narratives are fixed text that stays the same as the data changes. | ☐ |

<details><summary>💡 Hint</summary>

Visuals on a page react to each other, and narratives update with the data.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Line charts can also compare categorized values. | Yes | Learn says line charts can compare categorized values, especially trends. |
| Tables are useful when many related values must be displayed. | Yes | Learn says so. |
| Selecting a category in one visual has no effect on other visuals in a Power BI report. | No | Related visuals are linked and filter each other. |
| Smart narratives are fixed text that stays the same as the data changes. | No | Smart narratives update dynamically as data changes. |

Line charts compare; tables for many values; visuals interact; narratives update.

📘 Source: [Describe considerations for data visualization](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-data-visualization/4-data-visualizations)

</details>

## 43. `lp4m3-043`

Match each AI visual to what it does.

Choices: **Smart narrative** · **Copilot** · **Key influencers** · **Decomposition tree**

- Writes a text summary of what a visual shows
- Answers natural-language questions about report content
- Shows which factors most strongly drive a metric
- Drill down across several dimensions to find contributors

<details><summary>💡 Hint</summary>

Text summary, assistant, factors that matter, or drilling into a number?

</details>

<details><summary>✅ Answer</summary>

- Writes a text summary of what a visual shows → **Smart narrative**. Smart narratives generate summaries.
- Answers natural-language questions about report content → **Copilot**. Copilot answers questions with summaries and visuals.
- Shows which factors most strongly drive a metric → **Key influencers**. Key influencers.
- Drill down across several dimensions to find contributors → **Decomposition tree**. Decomposition tree.

Narrate, ask, explain drivers, decompose.

📘 Source: [Describe considerations for data visualization](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-data-visualization/4-data-visualizations)

</details>

## 44. `lp4m3-044`

A designer uses a pie chart to show monthly revenue for 36 months to reveal a trend. What's the better choice according to Learn?

- **A.** A map, for geographic areas
- **B.** A scatter plot, for one measure
- **C.** A card, for a single figure
- **D.** A line chart, for trends

<details><summary>✅ Answer</summary>

**D.** A line chart, for trends

- A: Maps are for locations.
- B: Scatter plots compare two measures.
- C: A card shows one figure.
- D: Correct. Line charts are for trends, often over time; pies are for proportions of a total.

Trends → line, not pie.

📘 Source: [Describe considerations for data visualization](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-data-visualization/4-data-visualizations)

</details>

## 45. `lp4m3-045`

A report author wants an executive page with one headline figure and a breakdown of revenue share by region. Which TWO visuals fit? (Select two.)

- **A.** A line chart for share of total
- **B.** A scatter plot for the headline figure
- **C.** A pie chart for revenue share
- **D.** A card for the headline figure

<details><summary>💡 Hint</summary>

One visual shows a single number. The other shows parts of a whole.

</details>

<details><summary>✅ Answer</summary>

**C.** A pie chart for revenue share  
**D.** A card for the headline figure

- A: Line charts show trends, not shares.
- B: Scatter plots compare two measures.
- C: Correct. Pie charts show proportions of a total.
- D: Correct. Cards show important single figures.

Headline → card; share of total → pie.

📘 Source: [Describe considerations for data visualization](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-data-visualization/4-data-visualizations)

</details>

---

Part of **DP-900 Prep**, a free course by Aryan Tripathi · [aryantripathi.dev/dp-900](https://aryantripathi.dev/dp-900) · Practice questions written from the public Microsoft Learn course DP-900T00. Not real exam questions. Not affiliated with Microsoft.
