# LP4 · M2: Explore fundamentals of real-time analytics

> **Learning path 4:** Explore data analytics in Azure · **Skill area 4:** Describe an analytics workload on Azure (25–30%) · about 38 min on Microsoft Learn  
> Study it interactively at [aryantripathi.dev/dp-900](https://aryantripathi.dev/dp-900/lp-4/explore-fundamentals-stream-processing)

Some answers can wait for tonight's batch job. Others are useless a minute late. You'll learn batch versus stream processing, and the Azure and Fabric tools for data that never stops arriving.

**In this lesson**

1. [Understand batch and stream processing](#understand-batch-and-stream-processing)
2. [Explore common elements of stream processing architecture](#explore-common-elements-of-stream-processing-architecture)
3. [Explore Microsoft Fabric Real-Time Intelligence](#explore-microsoft-fabric-real-time-intelligence)
4. [Explore Apache Spark structured streaming](#explore-apache-spark-structured-streaming)

## Understand batch and stream processing

📘 Microsoft Learn: [Understand batch and stream processing](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-stream-processing/2-batch-stream)

Counting cars on a road: **batch** is herding every car into a **car park** and counting them all at once later. **Streaming** is standing by the road and **counting each car as it passes**, minute by minute.

<!-- widget: BatchVsStream -->

```mermaid
---
title: Batch or stream?
---
flowchart TD
    Q{"How soon is the<br/>answer needed?"}
    Q -->|"Hours are fine"| B["Batch<br/>collect first,<br/>process together"]
    Q -->|"Seconds or less"| S["Stream<br/>process each event<br/>as it arrives"]
    B --> BE["Monthly bills,<br/>nightly reports,<br/>complex analysis"]
    S --> SE["Fraud and fire alarms,<br/>live dashboards,<br/>rolling averages"]
    S -->|"also save the events"| B
```

**Key facts**

- Data processing converts raw data into meaningful information. **Batch processing**: records are collected and stored, then processed together in one operation. **Stream processing**: a source is constantly monitored and processed **in real time** as events occur.
- Batches can run on a **schedule** (every hour), when a **certain amount of data** arrives, or on another **event**. Example: a credit card company sends **one monthly bill**.
- Batch advantages: large volumes processed efficiently at a convenient time; jobs scheduled at **off-peak** times. Disadvantages: **delay** before results; input must be fully prepared; errors or crashes can **stop the whole batch**; small data errors can prevent the job from running.
- Streaming examples: stock-market risk and rebalancing, real-time gaming incentives, location-based property recommendations, fire alarms that must react **immediately**.
- **Data scope**: batch can process all data; streaming sees the most recent data or a **rolling time window**. **Data size**: batch suits large datasets; streaming suits individual records or **micro batches**.
- **Latency**: batch is typically **a few hours**; streaming is **seconds or milliseconds**. **Analysis**: batch for **complex analytics**; streaming for simple responses, aggregates or **rolling averages**.
- Many solutions **combine** both: real-time dashboards plus persisting results for historical analysis. Streaming tech can also capture data just to store it for later batch processing.
- **Lambda architecture** combines batch and stream layers. **Delta** architecture is another combined pattern. **Kappa** is simpler: no separate batch layer; treat all data as a stream and **replay** it for reprocessing.

|   | Batch | Stream |
|---|---|---|
| Data scope | All data in the dataset | Most recent data or a rolling window |
| Data size | Large datasets | Individual records or micro batches |
| Latency | Typically a few hours | Seconds or milliseconds |
| Analysis | Complex analytics | Simple responses, aggregates, rolling averages |

> [!WARNING]
> **Exam traps**
>
> - Monthly credit card bill = **batch**. Fire alarm = **stream**.
> - Batch latency is **hours**; streaming is **seconds or milliseconds**.
> - **Kappa** removes the separate batch layer; **lambda** keeps both.

## Explore common elements of stream processing architecture

📘 Microsoft Learn: [Explore common elements of stream processing architecture](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-stream-processing/3-explore-common-elements)

A streaming system is a **conveyor belt**: something happens (**event**), it lands on the belt (**source**), a worker keeps watching and sorting (**perpetual query**), and results drop into a bin (**sink**): a file, table, dashboard or the next belt.

```mermaid
---
title: The four parts of a stream
---
flowchart LR
    E["Event<br/>sensor, click, log"] --> S["Source<br/>Event Hubs, IoT Hub, Kafka"]
    S --> P["Perpetual query<br/>filter and total<br/>over time windows"]
    P --> K["Sink<br/>file, table, queue"]
    P --> D["Real-time dashboard"]
```

**Key facts**

- An **event** generates data: a sensor signal, a social media post, a log entry.
- The data is captured in a **streaming source**: a folder or database table in simple cases, or a **queue** that ensures ordered, exactly-once processing in advanced cases.
- The data is processed, often by a **perpetual query** that selects, projects or **aggregates over temporal windows** (sensor emissions per minute).
- Results go to an **output (sink)**: a file, database table, real-time dashboard or another queue.
- Services: **Fabric Real-Time Intelligence** (Eventstreams, **Eventhouse** queried with **KQL**, Real-Time Dashboards, **Activator**), **Spark Structured Streaming** (open-source library on Databricks and Fabric), **Azure Stream Analytics** (PaaS streaming jobs, standalone or hybrid outside Fabric).
- Sources: **Azure Event Hubs** (high-volume events, ordered within a partition, **at-least-once** delivery), **Azure IoT Hub** (optimized for IoT devices), **ADLS Gen2**, **Apache Kafka** (open source, often with Spark).
- Sinks: **Event Hubs** (queue for downstream processing), **ADLS Gen2 / OneLake / Blob** (files), **Azure SQL Database, Databricks or Fabric** (tables), **Power BI** (real-time visuals).

| Stage | Examples |
|---|---|
| Event | Sensor signal, social post, log entry |
| Source | Event Hubs, IoT Hub, Kafka, ADLS Gen2 |
| Processing | Perpetual query: Stream Analytics, Spark Structured Streaming, Fabric RTI |
| Sink | Files (ADLS/OneLake/Blob), tables (SQL, Fabric, Databricks), Power BI, Event Hubs |

> [!WARNING]
> **Exam traps**
>
> - Event Hubs: ordered **within a partition**, **at-least-once** delivery.
> - IoT Hub is like Event Hubs but optimized for **IoT devices**.
> - Event Hubs can be a **source and a sink**.

## Explore Microsoft Fabric Real-Time Intelligence

📘 Microsoft Learn: [Explore Microsoft Fabric Real-Time Intelligence](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-stream-processing/4-fabric-real-time-intelligence)

Fabric Real-Time Intelligence is a **control room** inside Fabric: plug in live feeds, store and query them, watch them on **live dashboards**, and set **alarms** (Activator) that act the moment something happens.

```mermaid
---
title: Real-Time Intelligence, end to end
---
flowchart LR
    H["Real-Time hub<br/>find a stream"] --> S["Eventstream<br/>bring in and route"]
    S --> E["Eventhouse<br/>store, query with KQL"]
    E --> D["Real-Time Dashboard<br/>see it"]
    E --> A["Activator<br/>act on it"]
```

**Key facts**

- Fabric Real-Time Intelligence (RTI) is a set of tools for **ingesting, processing and analyzing streaming data**, covering the full pipeline from arrival to **visualization and automated action**, in one workspace.
- The **real-time hub** is a **centralized catalog** of streaming data sources across the organization: one place to **discover and share** streaming data for analysis by different teams.
- Choose a data stream, then use RTI tools to **explore** data and visualize **patterns, anomalies and forecasts**.
- **Real-Time Dashboards** make data easy to understand through visual tools, **natural language** and **Copilot**.
- **Activator** alerts turn insights into **real-time actions**.

> [!WARNING]
> **Exam traps**
>
> - **Real-time hub** = catalog to discover and share streams.
> - **Activator** = alerts and automated actions.
> - Everything happens in the **same Fabric workspace**.

## Explore Apache Spark structured streaming

📘 Microsoft Learn: [Explore Apache Spark structured streaming](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-stream-processing/5-spark-streaming)

Spark Structured Streaming treats a live stream like a **spreadsheet that keeps growing**: new rows keep arriving, and your query keeps updating. Saving to a **Delta table** gives you **one reliable table** for both the live feed and history.

```mermaid
---
title: A table that never stops growing
---
flowchart LR
    S["Streaming source<br/>Kafka, files, Event Hubs"] --> T["Spark Structured<br/>Streaming"]
    T --> U["Unbounded table<br/>new events are new rows"]
    U --> Q["Query<br/>group by window"]
    Q --> D["Delta table<br/>for later batch queries"]
```

**Key facts**

- **Apache Spark** processes very large data quickly by splitting work across a **cluster** in parallel. On Azure: **Microsoft Fabric** and **Azure Databricks**.
- Spark supports **Python, Scala, Java, R and SQL**, and handles **batch and stream** processing.
- **Spark Structured Streaming** is a library built into Spark: treat a live stream like a **table that keeps growing**.
- Steps: connect to a **streaming source** (Event Hubs, a folder of files, a network feed) → read into a **dataframe** that fills continuously → write a **query** (events per minute, running average) → write results to a **sink**.
- A good choice when you **already use Spark** and want to extend it to real-time streams.
- **Delta Lake** makes lake storage behave more like a database: **reliability** (tracked changes; failed writes don't corrupt data), **schema enforcement**, and **unified batch and streaming** (one Delta table as a streaming sink and a batch source).
- Spark runtimes in Fabric and Databricks have **built-in Delta Lake** support. Delta + Structured Streaming = one consistent store for **real-time ingestion and historical analysis**.

> [!WARNING]
> **Exam traps**
>
> - Structured Streaming = stream as an **ever-growing table** (dataframe).
> - Delta Lake: **reliability, schema enforcement, unified batch + streaming**.
> - Spark on Azure: **Fabric** and **Databricks**.

## Check yourself

- **Practice questions:** [lp4m2 on GitHub](../../practice/lp4m2.md), or [on the site](https://aryantripathi.dev/dp-900/lp-4/explore-fundamentals-stream-processing/practice) with hints and saved progress
- **Cheat sheet:** [Learning path 4](../cheatsheets/lp4.md)
- **Microsoft Learn exercise:** [Explore Microsoft Fabric Real-Time Intelligence](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-stream-processing/6-exercise-real-time-intelligence)
- **Hands-on lab:** [lp4-star-and-stream](../../labs/lp4-star-and-stream/README.md)

---

Part of **DP-900 Prep**, a free course by Aryan Tripathi · [aryantripathi.dev/dp-900](https://aryantripathi.dev/dp-900) · Written from the public Microsoft Learn course DP-900T00. Not affiliated with Microsoft.
