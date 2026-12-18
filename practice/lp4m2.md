# Practice: LP4 · M2 Explore fundamentals of real-time analytics

> 55 questions · try each one before opening the hint, then the answer · [lesson](../content/lessons/lp4m2.md) · [interactive version](https://aryantripathi.dev/dp-900/lp-4/explore-fundamentals-stream-processing)

## 1. `lp4m2-001`

A credit card company sends each customer one bill a month for all purchases. Which type of processing is this?

- **A.** Rolling window processing
- **B.** Batch processing
- **C.** Event processing in real time
- **D.** Stream processing

<details><summary>💡 Hint</summary>

Purchases are collected and handled together once a month.

</details>

<details><summary>✅ Answer</summary>

**B.** Batch processing

- A: Rolling windows are a streaming concept.
- B: Correct. Learn's example: one monthly bill instead of a bill per purchase is batch processing.
- C: Real-time event processing is streaming.
- D: Stream processing handles each event as it arrives.

Collect, then process together → batch.

📘 Source: [Understand batch and stream processing](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-stream-processing/2-batch-stream)

</details>

## 2. `lp4m2-002`

A building system must trigger alarms and unlock doors immediately when sensors detect smoke and heat. Which processing type fits?

- **A.** Stream processing
- **B.** Monthly reporting
- **C.** Weekly data warehouse loads
- **D.** Batch processing overnight

<details><summary>💡 Hint</summary>

Waiting even a few minutes would be dangerous.

</details>

<details><summary>✅ Answer</summary>

**A.** Stream processing

- A: Correct. Stream processing suits time-critical operations needing an instant response.
- B: Monthly reports can't react to a fire.
- C: Weekly loads are batch.
- D: An overnight batch would be far too late.

Instant response → stream processing.

📘 Source: [Understand batch and stream processing](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-stream-processing/2-batch-stream)

</details>

## 3. `lp4m2-003`

What is the typical latency of batch processing, according to Learn?

- **A.** Exactly one second
- **B.** Several years
- **C.** A few milliseconds
- **D.** A few hours

<details><summary>💡 Hint</summary>

Batch work is measured in a longer unit than streaming, but not in years.

</details>

<details><summary>✅ Answer</summary>

**D.** A few hours

- A: Learn doesn't give one second for batch.
- B: Years isn't a processing latency.
- C: Milliseconds describes streaming.
- D: Correct. Batch latency is typically a few hours.

Batch: hours. Stream: seconds or milliseconds.

📘 Source: [Understand batch and stream processing](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-stream-processing/2-batch-stream)

</details>

## 4. `lp4m2-004`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Batch jobs can be scheduled for off-peak times such as overnight. | ☐ |
| Stream processing waits until a full batch of data is collected before processing. | ☐ |
| Stream processing is beneficial when new data is generated continually. | ☐ |

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Batch jobs can be scheduled for off-peak times such as overnight. | Yes | Learn lists this as an advantage. |
| Stream processing waits until a full batch of data is collected before processing. | No | Stream processing handles each piece of data as it arrives. |
| Stream processing is beneficial when new data is generated continually. | Yes | Learn says so. |

Batch off-peak; stream processes each event; continuous data suits streaming.

📘 Source: [Understand batch and stream processing](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-stream-processing/2-batch-stream)

</details>

## 5. `lp4m2-005`

Counting cars as they pass each minute, instead of parking them all and counting later, is an example of what?

- **A.** Stream processing
- **B.** Normalization
- **C.** Batch processing
- **D.** Denormalization

<details><summary>💡 Hint</summary>

Each car is counted as it passes.

</details>

<details><summary>✅ Answer</summary>

**A.** Stream processing

- A: Correct. Counting cars as they pass in real time is Learn's streaming example.
- B: Normalization is a database design process.
- C: Parking and counting later is batch.
- D: Denormalization is a schema choice.

Count as they pass → streaming.

📘 Source: [Understand batch and stream processing](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-stream-processing/2-batch-stream)

</details>

## 6. `lp4m2-006`

Which kind of analysis does Learn say batch processing is typically used for?

- **A.** Complex analytics
- **B.** Simple rolling averages
- **C.** Single-event responses
- **D.** Instant fire alarms

<details><summary>✅ Answer</summary>

**A.** Complex analytics

- A: Correct. Batch processing is typically used for complex analytics.
- B: Rolling averages are typical streaming calculations.
- C: Single-event responses suit streaming.
- D: Instant alarms need streaming.

Complex analytics → batch.

📘 Source: [Understand batch and stream processing](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-stream-processing/2-batch-stream)

</details>

## 7. `lp4m2-007`

A streaming job reports the average temperature over the last 30 seconds, recalculated continuously. What does this window describe?

- **A.** A star schema date dimension
- **B.** A monthly batch of readings
- **C.** A rolling time window
- **D.** The full historical dataset

<details><summary>💡 Hint</summary>

It always covers the most recent 30 seconds and moves forward with time.

</details>

<details><summary>✅ Answer</summary>

**C.** A rolling time window

- A: Dimensions belong to warehouse schemas.
- B: Monthly batches are batch processing.
- C: Correct. Stream processing typically works on recent data or a rolling time window.
- D: Streaming doesn't usually see all historical data.

Streaming data scope → recent data / rolling windows.

📘 Source: [Understand batch and stream processing](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-stream-processing/2-batch-stream)

</details>

## 8. `lp4m2-008`

Match each characteristic to batch or stream processing.

Choices: **Batch** · **Stream**

- Handles large datasets efficiently
- Latency in seconds or milliseconds
- Individual records or micro batches
- Can process all the data in the dataset

<details><summary>💡 Hint</summary>

All collected data at once, or each event as it arrives?

</details>

<details><summary>✅ Answer</summary>

- Handles large datasets efficiently → **Batch**. Batch suits large datasets.
- Latency in seconds or milliseconds → **Stream**. Streaming is near-instant.
- Individual records or micro batches → **Stream**. Streaming processes small units.
- Can process all the data in the dataset → **Batch**. Batch can see everything.

Batch: big, complete, slower. Stream: small, recent, fast.

📘 Source: [Understand batch and stream processing](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-stream-processing/2-batch-stream)

</details>

## 9. `lp4m2-009`

A nightly batch job fails because a few records contain bad dates. Which batch disadvantage does this show?

- **A.** Batch jobs can't run during the night
- **B.** Batch processing has millisecond latency
- **C.** Batch can't process large datasets at all
- **D.** Small data errors can stop the whole job

<details><summary>💡 Hint</summary>

Batch input has to be ready and clean. What happens to the rest if a few records are bad?

</details>

<details><summary>✅ Answer</summary>

**D.** Small data errors can stop the whole job

- A: Running at night is a batch advantage.
- B: Batch latency is typically hours.
- C: Batch handles large datasets efficiently.
- D: Correct. Even small data errors can prevent the whole batch job from running.

Batch risk: one bad input can stop the job.

📘 Source: [Understand batch and stream processing](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-stream-processing/2-batch-stream)

</details>

## 10. `lp4m2-010`

Which TWO are real-world streaming examples from Learn? (Select two.)

- **A.** Rebalancing portfolios as prices move
- **B.** A monthly credit card bill
- **C.** A yearly archive of sales records
- **D.** Live, location-based property tips

<details><summary>✅ Answer</summary>

**A.** Rebalancing portfolios as prices move  
**D.** Live, location-based property tips

- A: Correct. Real-time stock tracking and rebalancing is a streaming example.
- B: A monthly bill is batch.
- C: A yearly archive is batch.
- D: Correct. Location-based property recommendations are streaming.

Stocks, gaming, location recommendations, alarms → streaming.

📘 Source: [Understand batch and stream processing](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-stream-processing/2-batch-stream)

</details>

## 11. `lp4m2-011`

A team shows a running total of cars this hour on a live dashboard, and also stores results to analyze traffic over the past year. What is this approach?

- **A.** Combining stream and batch
- **B.** Stream processing with no storage
- **C.** OLTP transaction processing
- **D.** Batch processing by itself

<details><summary>💡 Hint</summary>

There's a live dashboard and a yearly analysis. How many kinds of processing is that?

</details>

<details><summary>✅ Answer</summary>

**A.** Combining stream and batch

- A: Correct. Many solutions combine real-time dashboards with stored results for historical analysis.
- B: Results are also stored for history.
- C: OLTP records transactions; this is analytics.
- D: A live dashboard needs streaming.

Live + historical → combine stream and batch.

📘 Source: [Understand batch and stream processing](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-stream-processing/2-batch-stream)

</details>

## 12. `lp4m2-012`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Batch processes can be triggered when a certain amount of data has arrived. | ☐ |
| Captured streaming data can't be stored for later batch processing. | ☐ |
| Stream processing is mainly used for complex analytics over all historical data. | ☐ |

<details><summary>💡 Hint</summary>

Streams can be saved for later. Deep analysis of history suits the other approach.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Batch processes can be triggered when a certain amount of data has arrived. | Yes | Learn lists scheduled, amount-based and event-based triggers. |
| Captured streaming data can't be stored for later batch processing. | No | Learn: streaming tech is often used to capture data and store it for later batch processing. |
| Stream processing is mainly used for complex analytics over all historical data. | No | Streaming is for simple responses, aggregates and rolling averages. |

Batch triggers; streaming can feed batch; streaming is simple and recent.

📘 Source: [Understand batch and stream processing](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-stream-processing/2-batch-stream)

</details>

## 13. `lp4m2-013`

An architect wants one design without a separate batch layer, treating all data as a stream and replaying it to reprocess history. Which architecture is this?

- **A.** Star schema
- **B.** Lambda
- **C.** Kappa
- **D.** Medallion bronze layer

<details><summary>💡 Hint</summary>

One design drops the batch layer and replays the stream instead.

</details>

<details><summary>✅ Answer</summary>

**C.** Kappa

- A: A star schema is a warehouse design.
- B: Lambda keeps both batch and stream layers.
- C: Correct. Kappa eliminates the separate batch layer and replays the stream for reprocessing.
- D: Bronze is a medallion layer, not a processing architecture.

No batch layer, replay the stream → kappa.

📘 Source: [Understand batch and stream processing](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-stream-processing/2-batch-stream)

</details>

## 14. `lp4m2-014`

Put these lambda architecture steps in a sensible order.

- Capture data events from a streaming source in real time
- Periodically batch process non-streaming data into the analytical store
- Prepare streaming data for real-time analysis, often over time windows
- Present real-time and historical data with analytical tools

<details><summary>💡 Hint</summary>

New data is split into two paths, processed, and then brought back together for reports.

</details>

<details><summary>✅ Answer</summary>

1. Capture data events from a streaming source in real time
2. Prepare streaming data for real-time analysis, often over time windows
3. Periodically batch process non-streaming data into the analytical store
4. Present real-time and historical data with analytical tools

Capture → stream-process → batch-process → present.

📘 Source: [Understand batch and stream processing](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-stream-processing/2-batch-stream)

</details>

## 15. `lp4m2-015`

Match each scenario to batch or stream processing.

Choices: **Batch** · **Stream**

- Online game offering incentives based on live player behavior
- Reprocessing a full year of sales for a complex forecast
- Counting sensor readings per minute for a live dashboard
- Loading yesterday's orders into the warehouse overnight

<details><summary>✅ Answer</summary>

- Online game offering incentives based on live player behavior → **Stream**. Real-time engagement → streaming.
- Reprocessing a full year of sales for a complex forecast → **Batch**. Large dataset, complex analytics → batch.
- Counting sensor readings per minute for a live dashboard → **Stream**. Per-minute live aggregation → streaming.
- Loading yesterday's orders into the warehouse overnight → **Batch**. Scheduled off-peak load → batch.

Live and simple → stream; large and complex → batch.

📘 Source: [Understand batch and stream processing](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-stream-processing/2-batch-stream)

</details>

## 16. `lp4m2-016`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Lambda and delta architectures combine batch and stream processing. | ☐ |
| In a lambda architecture, stream processing results may also be stored for historical analysis. | ☐ |
| With batch processing, results arrive as soon as each record is generated. | ☐ |
| The kappa architecture keeps a separate batch layer. | ☐ |

<details><summary>💡 Hint</summary>

One of these architectures exists to avoid a second layer.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Lambda and delta architectures combine batch and stream processing. | Yes | Learn names both. |
| In a lambda architecture, stream processing results may also be stored for historical analysis. | Yes | Learn says so. |
| With batch processing, results arrive as soon as each record is generated. | No | There's often a delay between input and results. |
| The kappa architecture keeps a separate batch layer. | No | Kappa eliminates the separate batch layer. |

Lambda/delta combine; stream results can be stored; batch delays; kappa has no batch layer.

📘 Source: [Understand batch and stream processing](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-stream-processing/2-batch-stream)

</details>

## 17. `lp4m2-017`

A team compares batch and streaming for a new workload. Which TWO statements are correct? (Select two.)

- **A.** Batch input must be fully prepared before processing starts
- **B.** Batch processing guarantees millisecond latency
- **C.** Streaming typically works with micro batches or single records
- **D.** Streaming analyzes the entire historical dataset

<details><summary>💡 Hint</summary>

Batch works on a complete set. Streaming handles data in very small pieces.

</details>

<details><summary>✅ Answer</summary>

**A.** Batch input must be fully prepared before processing starts  
**C.** Streaming typically works with micro batches or single records

- A: Correct. All input data must be prepared before batch processing begins.
- B: Batch latency is typically hours.
- C: Correct. Streaming handles individual records or micro batches.
- D: Streaming typically sees recent data or a rolling window.

Batch needs prepared input; streaming handles small units.

📘 Source: [Understand batch and stream processing](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-stream-processing/2-batch-stream)

</details>

## 18. `lp4m2-018`

A retailer doesn't need real-time dashboards, but still captures clickstream events as they occur. What does Learn say is common here?

- **A.** Store them for later batch processing
- **B.** Discard the events until a report is needed
- **C.** Process each event in a monthly bill
- **D.** Load the events directly into OLTP tables

<details><summary>✅ Answer</summary>

**A.** Store them for later batch processing

- A: Correct. Streaming tech often captures real-time data and stores it for subsequent batch processing.
- B: Discarding events loses data.
- C: Monthly bills are a batch example, not how events are captured.
- D: Clickstream analytics doesn't belong in OLTP tables.

Capture now, batch later.

📘 Source: [Understand batch and stream processing](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-stream-processing/2-batch-stream)

</details>

## 19. `lp4m2-019`

Thousands of IoT devices send telemetry that must be ingested for stream processing. Which source service is optimized for IoT devices?

- **A.** Azure Files
- **B.** Power BI
- **C.** Azure SQL Managed Instance
- **D.** Azure IoT Hub

<details><summary>💡 Hint</summary>

The question names the type of device. One service is built to connect them.

</details>

<details><summary>✅ Answer</summary>

**D.** Azure IoT Hub

- A: Azure Files is file shares.
- B: Power BI is a sink for visuals.
- C: Managed Instance is a relational database.
- D: Correct. IoT Hub is like Event Hubs but optimized for IoT device data.

IoT device events → IoT Hub.

📘 Source: [Explore common elements of stream processing architecture](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-stream-processing/3-explore-common-elements)

</details>

## 20. `lp4m2-020`

In a stream processing architecture, where do processing results finally go?

- **A.** Into the event that created them
- **B.** Back to the original sensor
- **C.** Nowhere; streams aren't stored
- **D.** To an output, also called a sink

<details><summary>💡 Hint</summary>

Input comes from a source. What is the opposite end?

</details>

<details><summary>✅ Answer</summary>

**D.** To an output, also called a sink

- A: Events generate data; they don't receive results.
- B: Results don't return to the sensor.
- C: Results can be stored or visualized.
- D: Correct. Results are written to an output (sink): a file, table, dashboard or queue.

Processing results → sink.

📘 Source: [Explore common elements of stream processing architecture](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-stream-processing/3-explore-common-elements)

</details>

## 21. `lp4m2-021`

A team wants a PaaS service to define a streaming job that ingests from a source, applies a perpetual query and writes to an output, outside Fabric. Which service fits?

- **A.** Azure Stream Analytics
- **B.** Azure Table Storage
- **C.** Azure Data Lake Storage Gen2
- **D.** Microsoft Purview

<details><summary>✅ Answer</summary>

**A.** Azure Stream Analytics

- A: Correct. Stream Analytics is a PaaS streaming service, usable standalone or in hybrid scenarios outside Fabric.
- B: Table Storage is a key-value store.
- C: ADLS Gen2 is storage (a possible source or sink).
- D: Purview is governance.

PaaS streaming jobs → Azure Stream Analytics.

📘 Source: [Explore common elements of stream processing architecture](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-stream-processing/3-explore-common-elements)

</details>

## 22. `lp4m2-022`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| A sensor signal or a social media post can be an event that generates streaming data. | ☐ |
| Power BI can't receive stream processing results. | ☐ |
| A database table can't act as a streaming source. | ☐ |

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| A sensor signal or a social media post can be an event that generates streaming data. | Yes | Learn lists both. |
| Power BI can't receive stream processing results. | No | Power BI is listed as a sink for real-time visuals. |
| A database table can't act as a streaming source. | No | In simple cases it can be a folder or a database table. |

Events, sinks and simple sources.

📘 Source: [Explore common elements of stream processing architecture](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-stream-processing/3-explore-common-elements)

</details>

## 23. `lp4m2-023`

Which open-source data ingestion solution does Learn say is commonly used together with Apache Spark?

- **A.** Apache Gremlin
- **B.** Apache Avro
- **C.** Apache Kafka
- **D.** Apache Cassandra

<details><summary>💡 Hint</summary>

It's another Apache project, made for streams of messages.

</details>

<details><summary>✅ Answer</summary>

**C.** Apache Kafka

- A: Gremlin is a graph query language.
- B: Avro is a file format.
- C: Correct. Kafka is an open-source ingestion solution commonly used with Spark.
- D: Cassandra is a column-family database.

Kafka + Spark.

📘 Source: [Explore common elements of stream processing architecture](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-stream-processing/3-explore-common-elements)

</details>

## 24. `lp4m2-024`

A streaming query counts sensor emissions per minute, continuously. What does Learn call a query that keeps running on event data?

- **A.** A DDL statement
- **B.** A batch job
- **C.** A perpetual query
- **D.** A stored procedure

<details><summary>✅ Answer</summary>

**C.** A perpetual query

- A: DDL creates database objects.
- B: Batch jobs process collected data periodically.
- C: Correct. Event data is often processed by a perpetual query.
- D: Stored procedures run on command.

Always-running query on a stream → perpetual query.

📘 Source: [Explore common elements of stream processing architecture](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-stream-processing/3-explore-common-elements)

</details>

## 25. `lp4m2-025`

An architect needs high-volume event ingestion where events within a partition are delivered in order, with at-least-once delivery. Which service fits?

- **A.** Azure Event Hubs
- **B.** Azure Table Storage
- **C.** Azure SQL Database
- **D.** Azure Files

<details><summary>💡 Hint</summary>

Huge volumes of events, kept in order within a partition.

</details>

<details><summary>✅ Answer</summary>

**A.** Azure Event Hubs

- A: Correct. Event Hubs ingests high-volume events, ordered within a partition, with at-least-once delivery.
- B: Table Storage is key-value.
- C: SQL Database is relational.
- D: Azure Files is file shares.

High-volume, ordered per partition, at-least-once → Event Hubs.

📘 Source: [Explore common elements of stream processing architecture](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-stream-processing/3-explore-common-elements)

</details>

## 26. `lp4m2-026`

Match each stream processing sink to its purpose.

Choices: **Azure Event Hubs** · **ADLS Gen2 / OneLake / Blob** · **Azure SQL Database / Fabric** · **Microsoft Power BI**

- Queue processed data for further downstream processing
- Persist results as files
- Persist results in tables for querying
- Real-time reports and dashboards

<details><summary>💡 Hint</summary>

Another queue, files for later, tables to query, or a live chart?

</details>

<details><summary>✅ Answer</summary>

- Queue processed data for further downstream processing → **Azure Event Hubs**. Event Hubs can queue output.
- Persist results as files → **ADLS Gen2 / OneLake / Blob**. Storage services persist files.
- Persist results in tables for querying → **Azure SQL Database / Fabric**. Databases and Fabric store tables.
- Real-time reports and dashboards → **Microsoft Power BI**. Power BI visualizes.

Sinks: queues, files, tables, visuals.

📘 Source: [Explore common elements of stream processing architecture](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-stream-processing/3-explore-common-elements)

</details>

## 27. `lp4m2-027`

Match each Fabric Real-Time Intelligence component to its job.

Choices: **Eventstreams** · **Eventhouse** · **Real-Time Dashboards** · **Activator**

- Ingest, route and transform streaming data
- Database optimized for time-series and event data, queried with KQL
- Live data visualization
- Trigger automated actions when data meets conditions

<details><summary>💡 Hint</summary>

Capture events, store them, show them, or act on them?

</details>

<details><summary>✅ Answer</summary>

- Ingest, route and transform streaming data → **Eventstreams**. That's Eventstreams.
- Database optimized for time-series and event data, queried with KQL → **Eventhouse**. That's Eventhouse.
- Live data visualization → **Real-Time Dashboards**. That's Real-Time Dashboards.
- Trigger automated actions when data meets conditions → **Activator**. That's Activator.

Ingest, store/query, visualize, act.

📘 Source: [Explore common elements of stream processing architecture](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-stream-processing/3-explore-common-elements)

</details>

## 28. `lp4m2-028`

Which TWO services does Learn list as common sources for stream processing on Azure? (Select two.)

- **A.** Azure Event Hubs
- **B.** Microsoft Foundry
- **C.** Azure Data Lake Storage Gen2
- **D.** Azure Virtual Desktop

<details><summary>💡 Hint</summary>

One receives live events. The other is storage that a stream can read new files from.

</details>

<details><summary>✅ Answer</summary>

**A.** Azure Event Hubs  
**C.** Azure Data Lake Storage Gen2

- A: Correct. Event Hubs ingests high volumes of events.
- B: Foundry is an AI platform.
- C: Correct. ADLS Gen2 can also be a streaming source.
- D: AVD delivers desktops.

Sources: Event Hubs, IoT Hub, ADLS Gen2, Kafka.

📘 Source: [Explore common elements of stream processing architecture](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-stream-processing/3-explore-common-elements)

</details>

## 29. `lp4m2-029`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Spark Structured Streaming runs on Apache Spark-based services such as Azure Databricks and Fabric. | ☐ |
| Kusto Query Language (KQL) is designed for fast log and telemetry analysis. | ☐ |
| Azure Stream Analytics runs as a feature inside Microsoft Fabric. | ☐ |

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Spark Structured Streaming runs on Apache Spark-based services such as Azure Databricks and Fabric. | Yes | Learn says so. |
| Kusto Query Language (KQL) is designed for fast log and telemetry analysis. | Yes | Learn says so. |
| Azure Stream Analytics runs as a feature inside Microsoft Fabric. | No | It's usable for standalone or hybrid streaming outside Fabric. |

Spark streaming on Databricks/Fabric; KQL for telemetry; Stream Analytics outside Fabric.

📘 Source: [Explore common elements of stream processing architecture](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-stream-processing/3-explore-common-elements)

</details>

## 30. `lp4m2-030`

Order the general stream processing architecture from start to finish.

- A perpetual query processes the event data
- An event generates data
- Results are written to an output (sink)
- The data is captured in a streaming source

<details><summary>💡 Hint</summary>

Something happens, it's captured, it's processed, and the result is delivered.

</details>

<details><summary>✅ Answer</summary>

1. An event generates data
2. The data is captured in a streaming source
3. A perpetual query processes the event data
4. Results are written to an output (sink)

Event → source → perpetual query → sink.

📘 Source: [Explore common elements of stream processing architecture](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-stream-processing/3-explore-common-elements)

</details>

## 31. `lp4m2-031`

A pipeline needs processed events to be picked up by another downstream query. Which sink does Learn suggest for this?

- **A.** Power BI, to show a live chart
- **B.** Azure Event Hubs, as a queue
- **C.** Azure Virtual Desktop sessions
- **D.** A printed report for the next team

<details><summary>💡 Hint</summary>

Results must wait for another process to read them. Which sink works like a line?

</details>

<details><summary>✅ Answer</summary>

**B.** Azure Event Hubs, as a queue

- A: Power BI visualizes; it doesn't queue data for queries.
- B: Correct. Event Hubs can queue processed data for further downstream processing.
- C: AVD delivers desktops.
- D: Printed reports aren't sinks.

Chain streaming steps → queue output to Event Hubs.

📘 Source: [Explore common elements of stream processing architecture](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-stream-processing/3-explore-common-elements)

</details>

## 32. `lp4m2-032`

Match each requirement to the real-time service.

Choices: **Fabric Real-Time Intelligence** · **Spark Structured Streaming** · **Azure Stream Analytics**

- Integrated Fabric tools with Eventhouse, KQL and Activator
- Complex streaming code on Databricks the team already uses
- A PaaS streaming job for a hybrid scenario outside Fabric

<details><summary>💡 Hint</summary>

All-in-one SaaS, Spark code, or a managed PaaS engine with SQL-style queries?

</details>

<details><summary>✅ Answer</summary>

- Integrated Fabric tools with Eventhouse, KQL and Activator → **Fabric Real-Time Intelligence**. That's Fabric RTI.
- Complex streaming code on Databricks the team already uses → **Spark Structured Streaming**. Spark Structured Streaming on Spark services.
- A PaaS streaming job for a hybrid scenario outside Fabric → **Azure Stream Analytics**. Stream Analytics.

Fabric RTI, Spark, or Stream Analytics.

📘 Source: [Explore common elements of stream processing architecture](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-stream-processing/3-explore-common-elements)

</details>

## 33. `lp4m2-033`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| In advanced streaming, a queue can ensure events are processed in order and only once. | ☐ |
| Event Hubs guarantees exactly-once delivery for every event. | ☐ |
| AI assistance in Fabric Real-Time Intelligence can generate KQL from natural-language questions. | ☐ |
| Azure IoT Hub is designed for relational OLTP transactions. | ☐ |

<details><summary>💡 Hint</summary>

Event Hubs may deliver an event more than once. Devices send telemetry, not database transactions.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| In advanced streaming, a queue can ensure events are processed in order and only once. | Yes | Learn describes queue-based sources with this logic. |
| Event Hubs guarantees exactly-once delivery for every event. | No | Event Hubs guarantees at-least-once delivery. |
| AI assistance in Fabric Real-Time Intelligence can generate KQL from natural-language questions. | Yes | Learn says so. |
| Azure IoT Hub is designed for relational OLTP transactions. | No | IoT Hub is an ingestion service optimized for IoT device data. |

Queues order events; Event Hubs is at-least-once; Copilot writes KQL; IoT Hub for devices.

📘 Source: [Explore common elements of stream processing architecture](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-stream-processing/3-explore-common-elements)

</details>

## 34. `lp4m2-034`

A team must persist stream processing results as files for later analysis. Which TWO sinks does Learn list for this? (Select two.)

- **A.** Microsoft OneLake
- **B.** Azure Virtual Machines
- **C.** Azure IoT Hub
- **D.** Azure Blob Storage

<details><summary>💡 Hint</summary>

They need files to analyze later, so choose storage services.

</details>

<details><summary>✅ Answer</summary>

**A.** Microsoft OneLake  
**D.** Azure Blob Storage

- A: Correct. OneLake can persist results as files.
- B: VMs aren't listed as sinks.
- C: IoT Hub is an ingestion source.
- D: Correct. Blob Storage can persist results as files.

File sinks: ADLS Gen2, OneLake, Blob Storage.

📘 Source: [Explore common elements of stream processing architecture](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-stream-processing/3-explore-common-elements)

</details>

## 35. `lp4m2-035`

Which language does Learn say is used to query a Fabric Eventhouse?

- **A.** KQL (Kusto Query Language)
- **B.** PL/SQL
- **C.** MQL (MongoDB Query Language)
- **D.** CQL (Cassandra Query Language)

<details><summary>✅ Answer</summary>

**A.** KQL (Kusto Query Language)

- A: Correct. Eventhouse is queried using KQL.
- B: PL/SQL is Oracle's dialect.
- C: MQL is for MongoDB.
- D: CQL is for Cassandra.

Eventhouse → KQL.

📘 Source: [Explore common elements of stream processing architecture](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-stream-processing/3-explore-common-elements)

</details>

## 36. `lp4m2-036`

Teams across a company want one place in Fabric to discover and share streaming data sources. Which feature fits?

- **A.** Activator
- **B.** The real-time hub
- **C.** Dataflows Gen2
- **D.** OneLake shortcuts

<details><summary>✅ Answer</summary>

**B.** The real-time hub

- A: Activator triggers actions.
- B: Correct. The real-time hub is a centralized catalog for discovering and sharing streaming data.
- C: Dataflows transform data in batches.
- D: Shortcuts reference storage.

Catalog of streams → real-time hub.

📘 Source: [Explore Microsoft Fabric Real-Time Intelligence](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-stream-processing/4-fabric-real-time-intelligence)

</details>

## 37. `lp4m2-037`

Operations wants an automatic alert whenever a machine's live temperature passes a threshold. Which Fabric RTI feature turns insights into actions?

- **A.** Unity Catalog
- **B.** Activator alerts
- **C.** The real-time hub
- **D.** Fabric Warehouse

<details><summary>💡 Hint</summary>

A condition is met and something should happen automatically.

</details>

<details><summary>✅ Answer</summary>

**B.** Activator alerts

- A: Unity Catalog is Databricks governance.
- B: Correct. Activator alerts react in real time when conditions are met.
- C: The hub catalogs streams.
- D: Warehouse is for structured analytics.

Real-time alerts and actions → Activator.

📘 Source: [Explore Microsoft Fabric Real-Time Intelligence](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-stream-processing/4-fabric-real-time-intelligence)

</details>

## 38. `lp4m2-038`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Fabric Real-Time Intelligence covers the pipeline from data arrival to visualization and action. | ☐ |
| Real-Time Dashboards can be explored with natural language and Copilot. | ☐ |
| Real-Time Intelligence requires a separate workspace outside Fabric. | ☐ |

<details><summary>💡 Hint</summary>

It's part of Fabric. Check the row that places it elsewhere.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Fabric Real-Time Intelligence covers the pipeline from data arrival to visualization and action. | Yes | Learn says so. |
| Real-Time Dashboards can be explored with natural language and Copilot. | Yes | Learn says so. |
| Real-Time Intelligence requires a separate workspace outside Fabric. | No | It works within the same Fabric workspace. |

End-to-end, natural language, inside Fabric.

📘 Source: [Explore Microsoft Fabric Real-Time Intelligence](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-stream-processing/4-fabric-real-time-intelligence)

</details>

## 39. `lp4m2-039`

A plant manager wants a live screen showing machine data that anyone can understand, with the option to ask questions in plain English. Which RTI feature fits?

- **A.** The real-time hub catalog
- **B.** Lakeflow pipelines
- **C.** Azure Data Factory
- **D.** Real-Time Dashboards

<details><summary>✅ Answer</summary>

**D.** Real-Time Dashboards

- A: The hub catalogs streams; it isn't the live screen.
- B: Lakeflow is a Databricks pipeline framework.
- C: ADF builds pipelines.
- D: Correct. Real-Time Dashboards are accessible through visual tools, natural language and Copilot.

Live, understandable visuals → Real-Time Dashboards.

📘 Source: [Explore Microsoft Fabric Real-Time Intelligence](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-stream-processing/4-fabric-real-time-intelligence)

</details>

## 40. `lp4m2-040`

Which TWO things can RTI tools help visualize when exploring a data stream, according to Learn? (Select two.)

- **A.** Forecast quantities
- **B.** VM disk page sizes
- **C.** Database normalization forms
- **D.** Anomalies

<details><summary>💡 Hint</summary>

One is something unusual; the other is a prediction.

</details>

<details><summary>✅ Answer</summary>

**A.** Forecast quantities  
**D.** Anomalies

- A: Correct. They also visualize forecasting quantities.
- B: Disk page sizes aren't relevant.
- C: Normalization isn't an RTI visualization.
- D: Correct. RTI tools visualize data patterns and anomalies.

RTI explores patterns, anomalies and forecasts.

📘 Source: [Explore Microsoft Fabric Real-Time Intelligence](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-stream-processing/4-fabric-real-time-intelligence)

</details>

## 41. `lp4m2-041`

Order the Fabric Real-Time Intelligence workflow Learn describes.

- Choose a data stream from your organization or sources
- Explore the data and visualize patterns and anomalies
- Set up Activator alerts to react in real time
- Share insights on Real-Time Dashboards

<details><summary>💡 Hint</summary>

You need to find or connect the stream before you can process, store and act on it.

</details>

<details><summary>✅ Answer</summary>

1. Choose a data stream from your organization or sources
2. Explore the data and visualize patterns and anomalies
3. Share insights on Real-Time Dashboards
4. Set up Activator alerts to react in real time

Choose → explore → dashboard → act.

📘 Source: [Explore Microsoft Fabric Real-Time Intelligence](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-stream-processing/4-fabric-real-time-intelligence)

</details>

## 42. `lp4m2-042`

Match each Real-Time Intelligence feature to its purpose.

Choices: **Real-time hub** · **Real-Time Dashboards** · **Activator**

- Single place to discover and share streaming data
- Visual, natural-language exploration of live data
- React automatically when a condition is met

<details><summary>💡 Hint</summary>

Find streams, see them, or react to them?

</details>

<details><summary>✅ Answer</summary>

- Single place to discover and share streaming data → **Real-time hub**. The hub is a centralized catalog.
- Visual, natural-language exploration of live data → **Real-Time Dashboards**. Dashboards with Copilot.
- React automatically when a condition is met → **Activator**. Activator alerts.

Discover, visualize, act.

📘 Source: [Explore Microsoft Fabric Real-Time Intelligence](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-stream-processing/4-fabric-real-time-intelligence)

</details>

## 43. `lp4m2-043`

Two teams each build their own copies of the same stream because they don't know the other exists. Which RTI feature addresses this?

- **A.** The real-time hub, a shared catalog
- **B.** A nightly batch export of each stream
- **C.** A second Fabric tenant for one team
- **D.** More Activator alerts for each team

<details><summary>💡 Hint</summary>

The teams can't see what already exists. What would help them discover it?

</details>

<details><summary>✅ Answer</summary>

**A.** The real-time hub, a shared catalog

- A: Correct. The hub catalogs data sources so streaming data can be discovered and shared across teams.
- B: Batch exports duplicate data.
- C: Another tenant makes sharing harder.
- D: Alerts don't make streams discoverable.

Discover and share → real-time hub.

📘 Source: [Explore Microsoft Fabric Real-Time Intelligence](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-stream-processing/4-fabric-real-time-intelligence)

</details>

## 44. `lp4m2-044`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| The real-time hub supports sharing streaming data across different teams and domains. | ☐ |
| Activator is used to catalog data sources. | ☐ |
| RTI tools can help with forecasting. | ☐ |

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| The real-time hub supports sharing streaming data across different teams and domains. | Yes | Learn says so. |
| Activator is used to catalog data sources. | No | Activator sets up alerts and actions; the hub catalogs. |
| RTI tools can help with forecasting. | Yes | Learn mentions forecasting quantities. |

Hub shares; Activator acts; forecasts are possible.

📘 Source: [Explore Microsoft Fabric Real-Time Intelligence](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-stream-processing/4-fabric-real-time-intelligence)

</details>

## 45. `lp4m2-045`

A team already uses Spark for batch processing and wants to add real-time stream processing with the same skills. What does Learn suggest?

- **A.** Spark Structured Streaming
- **B.** Azure Files shares (SMB)
- **C.** Azure Table Storage
- **D.** Power BI Desktop reports

<details><summary>💡 Hint</summary>

They want to keep their Spark skills and add streaming.

</details>

<details><summary>✅ Answer</summary>

**A.** Spark Structured Streaming

- A: Correct. Structured Streaming is a good choice when you already use Spark and want to extend to streams.
- B: Azure Files is file shares.
- C: Table Storage is a key-value store.
- D: Power BI Desktop builds reports.

Already on Spark + streaming → Structured Streaming.

📘 Source: [Explore Apache Spark structured streaming](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-stream-processing/5-spark-streaming)

</details>

## 46. `lp4m2-046`

Which two Azure services does Learn list for running Apache Spark?

- **A.** Azure Files and Azure Tables
- **B.** Microsoft Fabric and Azure Databricks
- **C.** Power BI and Excel
- **D.** Azure DNS and Azure Monitor

<details><summary>💡 Hint</summary>

Look for two analytics platforms, not storage, network or office tools.

</details>

<details><summary>✅ Answer</summary>

**B.** Microsoft Fabric and Azure Databricks

- A: Files and Tables are storage services.
- B: Correct. Learn lists Microsoft Fabric and Azure Databricks.
- C: Power BI and Excel are analysis tools.
- D: DNS and Monitor aren't Spark services.

Spark on Azure → Fabric and Databricks.

📘 Source: [Explore Apache Spark structured streaming](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-stream-processing/5-spark-streaming)

</details>

## 47. `lp4m2-047`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Spark splits work across many machines in a cluster to run in parallel. | ☐ |
| Spark can handle both batch and stream processing. | ☐ |
| Spark code can be written in SQL but not in Python. | ☐ |

<details><summary>💡 Hint</summary>

Spark supports several languages, and it's known for spreading work over a cluster.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Spark splits work across many machines in a cluster to run in parallel. | Yes | Learn says so. |
| Spark can handle both batch and stream processing. | Yes | Learn says so. |
| Spark code can be written in SQL but not in Python. | No | Spark supports Python, Scala, Java, R and SQL. |

Cluster-parallel, batch and stream, many languages.

📘 Source: [Explore Apache Spark structured streaming](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-stream-processing/5-spark-streaming)

</details>

## 48. `lp4m2-048`

In Spark Structured Streaming, incoming events are read into a structure that keeps filling as new data arrives. What is it?

- **A.** A page blob
- **B.** A dataframe
- **C.** A star schema
- **D.** A stored procedure

<details><summary>💡 Hint</summary>

It's Spark's table-like structure for data.

</details>

<details><summary>✅ Answer</summary>

**B.** A dataframe

- A: Page blobs store VM disks.
- B: Correct. Spark reads incoming data into a dataframe that continuously fills with new rows.
- C: Star schemas are warehouse designs.
- D: Stored procedures are database code.

Streaming data → continuously growing dataframe.

📘 Source: [Explore Apache Spark structured streaming](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-stream-processing/5-spark-streaming)

</details>

## 49. `lp4m2-049`

A streaming job writes to a Delta table, and a nightly batch report reads the same table. Which Delta Lake benefit makes this work?

- **A.** Unified batch and streaming
- **B.** Row-level encryption for each row
- **C.** Automatic conversion to XML
- **D.** Graph traversal of the rows

<details><summary>✅ Answer</summary>

**A.** Unified batch and streaming

- A: Correct. The same Delta table can be a streaming sink and a batch source.
- B: Learn lists reliability, schema enforcement and unified batch/streaming.
- C: Delta doesn't convert to XML.
- D: Graph traversal isn't a Delta feature.

One table for live and historical → unified batch and streaming.

📘 Source: [Explore Apache Spark structured streaming](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-stream-processing/5-spark-streaming)

</details>

## 50. `lp4m2-050`

Which TWO Delta Lake benefits does Learn list? (Select two.)

- **A.** Failed writes don't corrupt data
- **B.** Data must match a defined schema to be accepted
- **C.** Delta replaces the need for any storage
- **D.** Delta stores data as a graph

<details><summary>💡 Hint</summary>

One benefit is about jobs that stop halfway, the other is about structure.

</details>

<details><summary>✅ Answer</summary>

**A.** Failed writes don't corrupt data  
**B.** Data must match a defined schema to be accepted

- A: Correct. Reliability: tracked changes mean partial or failed writes don't corrupt data.
- B: Correct. Schema enforcement prevents incompatible records.
- C: Delta is a storage format on the lake.
- D: Delta stores tables on Parquet files.

Delta: reliability, schema enforcement, unified batch + streaming.

📘 Source: [Explore Apache Spark structured streaming](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-stream-processing/5-spark-streaming)

</details>

## 51. `lp4m2-051`

Order the steps of processing a stream with Spark Structured Streaming.

- Connect to a streaming source such as Event Hubs
- Read incoming data into a dataframe
- Write a query, such as events per minute
- Write the results to a sink

<details><summary>✅ Answer</summary>

1. Connect to a streaming source such as Event Hubs
2. Read incoming data into a dataframe
3. Write a query, such as events per minute
4. Write the results to a sink

Source → dataframe → query → sink.

📘 Source: [Explore Apache Spark structured streaming](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-stream-processing/5-spark-streaming)

</details>

## 52. `lp4m2-052`

A plain data lake lets bad records with the wrong columns slip in and breaks reports. Which Delta Lake feature prevents this?

- **A.** Hierarchical namespace
- **B.** Lifecycle management
- **C.** Archive tier
- **D.** Schema enforcement

<details><summary>✅ Answer</summary>

**D.** Schema enforcement

- A: The hierarchical namespace organizes folders; it doesn't validate records.
- B: Lifecycle management tiers blobs.
- C: Archive is a storage tier.
- D: Correct. Schema enforcement requires data to match a defined structure before it's accepted.

Reject incompatible records → schema enforcement.

📘 Source: [Explore Apache Spark structured streaming](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-stream-processing/5-spark-streaming)

</details>

## 53. `lp4m2-053`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| By default, a plain data lake guarantees that data is complete and correctly structured. | ☐ |
| Spark runtimes in Fabric and Databricks include built-in Delta Lake support. | ☐ |
| Delta Lake with Spark Structured Streaming gives one consistent store for real-time and historical analysis. | ☐ |
| Structured Streaming waits for all data to arrive before any query runs. | ☐ |

<details><summary>💡 Hint</summary>

Plain files give no guarantees. Streaming queries don't wait for an end.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| By default, a plain data lake guarantees that data is complete and correctly structured. | No | By default it's just files; Delta Lake adds those guarantees. |
| Spark runtimes in Fabric and Databricks include built-in Delta Lake support. | Yes | Learn says so. |
| Delta Lake with Spark Structured Streaming gives one consistent store for real-time and historical analysis. | Yes | Learn says so. |
| Structured Streaming waits for all data to arrive before any query runs. | No | It treats the stream like a table that keeps growing as data arrives. |

Delta adds guarantees; built in to Fabric and Databricks; one store; growing table.

📘 Source: [Explore Apache Spark structured streaming](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-stream-processing/5-spark-streaming)

</details>

## 54. `lp4m2-054`

Match each statement to Spark Structured Streaming or Delta Lake.

Choices: **Spark Structured Streaming** · **Delta Lake**

- A library built into Spark for working with streaming data
- An open-source storage format that makes the lake behave more like a database
- Reads events into a continuously growing dataframe
- Tracks changes so failed writes don't corrupt data

<details><summary>💡 Hint</summary>

One processes events as they arrive. The other is how tables are stored.

</details>

<details><summary>✅ Answer</summary>

- A library built into Spark for working with streaming data → **Spark Structured Streaming**. Structured Streaming is the Spark library.
- An open-source storage format that makes the lake behave more like a database → **Delta Lake**. Delta Lake adds database-like guarantees.
- Reads events into a continuously growing dataframe → **Spark Structured Streaming**. Structured Streaming uses dataframes.
- Tracks changes so failed writes don't corrupt data → **Delta Lake**. Delta's reliability benefit.

Structured Streaming processes; Delta Lake stores reliably.

📘 Source: [Explore Apache Spark structured streaming](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-stream-processing/5-spark-streaming)

</details>

## 55. `lp4m2-055`

An architect wants one design for real-time ingestion and historical analysis in Databricks. Which TWO choices match Learn? (Select two.)

- **A.** A separate CSV store for history
- **B.** Azure Files shares for live events
- **C.** Delta tables as sink and batch source
- **D.** Structured Streaming for the stream

<details><summary>💡 Hint</summary>

One choice processes live events. The other stores data so both live and historical queries can use it.

</details>

<details><summary>✅ Answer</summary>

**C.** Delta tables as sink and batch source  
**D.** Structured Streaming for the stream

- A: Separate stores are what Delta helps avoid.
- B: Azure Files isn't a streaming sink in this design.
- C: Correct. Delta tables serve both streaming and batch.
- D: Correct. Structured Streaming processes the live data.

Structured Streaming + Delta = one consistent store.

📘 Source: [Explore Apache Spark structured streaming](https://learn.microsoft.com/en-us/training/modules/explore-fundamentals-stream-processing/5-spark-streaming)

</details>

---

Part of **DP-900 Prep**, a free course by Aryan Tripathi · [aryantripathi.dev/dp-900](https://aryantripathi.dev/dp-900) · Practice questions written from the public Microsoft Learn course DP-900T00. Not real exam questions. Not affiliated with Microsoft.
