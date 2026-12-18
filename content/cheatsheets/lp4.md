# LP4 cheat sheet: Explore data analytics in Azure

> Skill area 4 (25–30% of the exam) · one page to review before the exam · full lessons in [content/lessons](../lessons/) · practise at [aryantripathi.dev/dp-900](https://aryantripathi.dev/dp-900/lp-4)

## Which one?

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

## Must remember

### M1: Explore fundamentals of large-scale analytics

- Semantic models compute aggregations **at query time**; cubes pre-aggregated them.
- **Direct Lake** reads Delta tables in OneLake **without importing a copy**.
- **Unity Catalog** = Databricks governance; **Genie** = Databricks natural-language Q&A.
- Shortcut = **no copy**; mirroring = **continuous replica**.
- Dataflows Gen2 use **Power Query**, low-code.
- Azure Data Factory uses **linked services**; Fabric uses **connections**.
- Star schema = facts + dimensions; snowflake = **extra tables for dimension hierarchies**.
- Lake = **schema-on-read**; warehouse enforces schema on write.
- Fabric Lakehouse creates a **SQL analytics endpoint automatically**.

Lesson: [lp4m1](../lessons/lp4m1.md) · Practice: [lp4m1](../../practice/lp4m1.md)

### M2: Explore fundamentals of real-time analytics

- Monthly credit card bill = **batch**. Fire alarm = **stream**.
- Batch latency is **hours**; streaming is **seconds or milliseconds**.
- **Kappa** removes the separate batch layer; **lambda** keeps both.
- Event Hubs: ordered **within a partition**, **at-least-once** delivery.
- IoT Hub is like Event Hubs but optimized for **IoT devices**.
- Event Hubs can be a **source and a sink**.
- **Real-time hub** = catalog to discover and share streams.
- **Activator** = alerts and automated actions.
- Everything happens in the **same Fabric workspace**.
- Structured Streaming = stream as an **ever-growing table** (dataframe).
- Delta Lake: **reliability, schema enforcement, unified batch + streaming**.
- Spark on Azure: **Fabric** and **Databricks**.

Lesson: [lp4m2](../lessons/lp4m2.md) · Practice: [lp4m2](../../practice/lp4m2.md)

### M3: Explore fundamentals of data visualization

- Full modeling → **Desktop**; browser editing in the service is **limited** (Fabric adds web-based editing).
- Copilot needs **F2+**, **P1+** or a **Fabric Copilot capacity**.
- Direct Lake's lightweight refresh is called **framing**.
- Measures = **numbers**; dimensions = **ways to slice**.
- Import mode uses **VertiPaq**, an in-memory **columnar** store.
- Relationships and hierarchies are built in **Model view**.
- Correlation between **two measures** → **scatter**, not line.
- Q&A visual is being retired (**February 2027**); use **Copilot**.
- Key influencers = **what drives** a metric; decomposition tree = **drill across dimensions**.

Lesson: [lp4m3](../lessons/lp4m3.md) · Practice: [lp4m3](../../practice/lp4m3.md)

---

Part of **DP-900 Prep**, a free course by Aryan Tripathi · [aryantripathi.dev/dp-900](https://aryantripathi.dev/dp-900) · Written from the public Microsoft Learn course DP-900T00. Not affiliated with Microsoft.
