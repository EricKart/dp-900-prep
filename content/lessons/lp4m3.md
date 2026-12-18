# LP4 · M3: Explore fundamentals of data visualization

> **Learning path 4:** Explore data analytics in Azure · **Skill area 4:** Describe an analytics workload on Azure (25–30%) · about 39 min on Microsoft Learn  
> Study it interactively at [aryantripathi.dev/dp-900](https://aryantripathi.dev/dp-900/lp-4/explore-fundamentals-data-visualization)

Data earns its keep when somebody can read it. You'll learn the Power BI workflow, how a data model turns tables into answers, and which chart suits which question.

**In this lesson**

1. [Describe Power BI tools and workflow](#describe-power-bi-tools-and-workflow)
2. [Describe core concepts of data modeling](#describe-core-concepts-of-data-modeling)
3. [Describe considerations for data visualization](#describe-considerations-for-data-visualization)

## Describe Power BI tools and workflow

📘 Microsoft Learn: [Describe Power BI tools and workflow](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-data-visualization/2-power-bi)

Power BI is a **kitchen and a restaurant**. **Power BI Desktop** is the kitchen where you prepare data and cook reports. The **Power BI service** is the restaurant where business users enjoy them in a browser or on their phone. Fabric puts the kitchen in the browser too.

```mermaid
---
title: From data to phone screen
---
flowchart LR
    D["Data sources"] --> P["Power BI Desktop<br/>connect, model, design"]
    P -->|"publish"| S["Power BI service<br/>share, refresh, dashboards"]
    S --> W["Web browser"]
    S --> M["Power BI<br/>mobile app"]
```

**Key facts**

- Excel charts and notebook widgets can visualize data, but enterprise analytics needs an integrated solution for **complex modeling, interactive reporting and secure sharing**.
- **Power BI** is a suite of tools and services and a **core workload of Microsoft Fabric**.
- Typical workflow: **Power BI Desktop** (a **Windows** app) to import data from many sources, combine it in a model and create interactive reports.
- Then **publish** to the **Power BI service** (cloud): business users interact with reports; you can **schedule refreshes**, **share** reports, and build **dashboards** and **apps**. Basic modeling and editing in the browser is **limited** compared with Desktop.
- Users consume content in a **web browser** or the **Power BI phone app**.
- In Fabric: **workspaces** (collaborate in the browser), shared **semantic models**, **Direct Lake** (loads Delta tables from OneLake into memory without copying; a lightweight refresh called **framing** points the model at the latest data), and **web-based report editing**.
- **Copilot in Power BI** needs a paid **Fabric capacity (F2 or higher)**, **Power BI Premium (P1 or higher)** or a **Fabric Copilot capacity**; it can **summarize a report**, **create report pages** and **write DAX**, in Desktop and the service.
- The **custom smart narrative** (Narrative visual) works **without a Copilot license**; its Copilot mode needs one.

| Tool | Used for |
|---|---|
| Power BI Desktop (Windows) | Import data, build the model, create reports |
| Power BI service (cloud) | Publish, share, schedule refresh, dashboards and apps |
| Power BI phone app | Consume reports and dashboards on mobile |
| Fabric workspace | Browser-based collaboration, web report editing, Direct Lake |

> [!WARNING]
> **Exam traps**
>
> - Full modeling → **Desktop**; browser editing in the service is **limited** (Fabric adds web-based editing).
> - Copilot needs **F2+**, **P1+** or a **Fabric Copilot capacity**.
> - Direct Lake's lightweight refresh is called **framing**.

## Describe core concepts of data modeling

📘 Microsoft Learn: [Describe core concepts of data modeling](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-data-visualization/3-data-modeling)

A data model is a **map for answering questions**: **measures** are the numbers you add up (revenue), **dimensions** are the ways you slice them (by product, customer, month), and **hierarchies** let you zoom from year to month to day.

```mermaid
---
title: A star schema
---
flowchart LR
    F["Sales fact table<br/>measures: revenue, quantity"]
    P["Product<br/>dimension"] --> F
    C["Customer<br/>dimension"] --> F
    T["Time<br/>dimension"] --> F
    T --> H["Hierarchy<br/>year, month, day"]
    F --> A["Revenue by month,<br/>product or city"]
```

**Key facts**

- **Analytical models** (called **semantic models** in Fabric and Power BI) structure data for analysis from related tables, defining **measures** (numeric values to analyze) and **dimensions** (entities to aggregate by).
- **Dimension tables** represent entities to group or filter by; each row has a **unique key** and attribute columns. Most models include a **Time** dimension.
- **Fact tables** store numeric measures; each row is a **recorded event**, such as a sales transaction.
- Fact table + dimension tables = **star schema**; dimensions linked to further detail tables (Category → Product) = **snowflake schema**.
- **Import mode**: Power BI stores data in an in-memory **columnar** store using the **VertiPaq** engine; aggregations are calculated **at query time**.
- **Attribute hierarchies** let you **drill up or down**: products under categories, customers by city, days → months → years; values are computed at each level at query time.
- In **Power BI Desktop**, use **Model view** to create relationships, define hierarchies, set data types and display formats.
- If data is in **OneLake**, use **Direct Lake** to load Delta tables into memory without copying them into the model.

| Concept | Meaning | Example |
|---|---|---|
| Measure | Numeric value to analyze | Revenue, quantity |
| Dimension | Entity to aggregate or filter by | Product, customer, time |
| Fact table | Rows of recorded events with measures | Sales transactions |
| Hierarchy | Levels to drill up/down | Year → month → day |

> [!WARNING]
> **Exam traps**
>
> - Measures = **numbers**; dimensions = **ways to slice**.
> - Import mode uses **VertiPaq**, an in-memory **columnar** store.
> - Relationships and hierarchies are built in **Model view**.

## Describe considerations for data visualization

📘 Microsoft Learn: [Describe considerations for data visualization](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-data-visualization/4-data-visualizations)

Pick the chart for the question: **compare categories** → bars; **trend over time** → line; **share of a total** → pie; **two numbers related?** → scatter; **where?** → map; **one key number** → a card.

```mermaid
---
title: Pick the chart from the question
---
flowchart TD
    Q{"What is the question?"}
    Q -->|"The exact figures"| T["Table or card"]
    Q -->|"Compare categories"| B["Bar or column chart"]
    Q -->|"Change over time"| L["Line chart"]
    Q -->|"Parts of a whole"| P["Pie chart"]
    Q -->|"Are two numbers related?"| S["Scatter plot"]
    Q -->|"Values by place"| M["Map"]
```

**Key facts**

- Power BI has many built-in visuals, extendable with **custom and third-party** visuals.
- **Tables and text**: tables for many related values; **cards** for important single figures.
- **Bar and column charts**: compare numeric values for **discrete categories**.
- **Line charts**: compare categorized values and examine **trends, often over time**.
- **Pie charts**: compare categorized values as **proportions of a total**.
- **Scatter plots**: compare **two numeric measures** to find a **relationship or correlation**.
- **Maps**: compare values across **geographic areas**.
- Power BI reports are **interactive**: selecting a category in one visual **filters and highlights** related visuals.
- AI visuals: **smart narratives** (written summaries), **Copilot** (natural-language questions; the recommended replacement for the **Q&A visual**, retiring **February 2027**), **key influencers** (what drives a metric), **decomposition tree** (drill across dimensions to see contributors).

| Question | Visual |
|---|---|
| Compare values across categories | Bar or column chart |
| Trend over time | Line chart |
| Proportions of a total | Pie chart |
| Relationship between two numbers | Scatter plot |
| Values by location | Map |
| One important figure | Card |

> [!WARNING]
> **Exam traps**
>
> - Correlation between **two measures** → **scatter**, not line.
> - Q&A visual is being retired (**February 2027**); use **Copilot**.
> - Key influencers = **what drives** a metric; decomposition tree = **drill across dimensions**.

## Check yourself

- **Practice questions:** [lp4m3 on GitHub](../../practice/lp4m3.md), or [on the site](https://aryantripathi.dev/dp-900/lp-4/explore-fundamentals-data-visualization/practice) with hints and saved progress
- **Cheat sheet:** [Learning path 4](../cheatsheets/lp4.md)
- **Microsoft Learn exercise:** [Explore fundamentals of data visualization with Power BI](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-data-visualization/5-exercise-power-bi)
- **Hands-on lab:** [lp4-star-and-stream](../../labs/lp4-star-and-stream/README.md)

---

Part of **DP-900 Prep**, a free course by Aryan Tripathi · [aryantripathi.dev/dp-900](https://aryantripathi.dev/dp-900) · Written from the public Microsoft Learn course DP-900T00. Not affiliated with Microsoft.
