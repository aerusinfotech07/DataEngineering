# Data Engineering – Data Collection

> **Goal:** Understand how data is captured and moved into the data platform—batch vs streaming, push vs pull, and common patterns.

---

## Data Engineering - Data Collection

### Overview
Data collection involves gathering and analyzing information from various sources to solve research problems, answer questions, and predict trends. This process is challenging for research, analysis, and decision making in social science, business, and healthcare. Data collection involves identifying data types, their sources, and the methods used to gather information. Many external systems such as Facebook, Google, Shopify, and HubSpot generate crucial customer data in addition to the extensive data produced by internal applications.

High-quality data is required for accurate decision making and analysis. For data engineers, collecting data is the primary step, followed by setting up the data.

Data collection is a process that evolves with technology, providing more data in various forms than before. It supports decision making through methods such as telephone surveys, in-person interviews, and mail-in comments. Data collection involves gathering accurate data for research, decision making, and analysis across various sectors.

### Primary Data Collection
Primary data collection involves gathering original data directly from the source or through direct interaction with respondents. This method provides information specific to research objectives.

- Structured surveys collect data from groups or individuals through telephone calls, mail, face-to-face interviews, or online platforms.
- Interviews involve direct interaction between the researcher and the respondent via video conferencing, in person, or over the phone.
- Observations record behaviors, actions, or events in their natural environment and are effective for studying human interactions and behavior.

### Secondary Data Collection
Secondary data collection involves using data from established sources. These sources include online databases, government and public data, and research studies.

- Online databases provide access to economic data, social surveys, and research articles.
- Public data includes information shared by individuals, organizations, or communities on public platforms, social media, and websites.
- Published data includes academic journals, books, government reports, newspapers, and other materials that provide relevant data for research.

### Techniques for Data Extraction
The following techniques are categorized into different interview types:

- Sentence completion uses incomplete sentences to gain more insight into respondents ideas by observing how they complete them.
- Mobile surveys use smartphones to conduct surveys via SMS or mobile apps.
- Observation is a simple and effective method where researchers directly observe behavior with minimal intrusion, best suited for small-scale situations.

### Importance of Data Collection
Accurate data collection determines research integrity, whether the study involves quantitative data or not. Using appropriate and updated data gathering tools helps minimize errors.

Ineffective data collection can lead to:
- Decisions that compromise public policy.
- Incomplete conclusions that waste resources.
- Harm to human or animal participants.
- Misleading other researchers into unproductive research paths.
- Studies that fail validation and replication.

## 1. What Is Data Collection?

**Data collection** (ingestion) is the process of **bringing data from source systems** into a controlled environment (data lake, warehouse, or message bus) where it can be stored, processed, and consumed.

It answers:

- **What** is collected? (events, tables, files, API responses)  
- **When**? (real-time, near real-time, hourly, daily)  
- **How**? (APIs, database replication, file drops, agents, CDC)  

---

## 2. Ingestion Modes

| Mode | Description | Typical use |
|------|-------------|-------------|
| **Batch** | Data moved in **scheduled chunks** (files, table snapshots) | Daily sales export, nightly warehouse load |
| **Micro-batch** | Small batches every few minutes | Near–real-time dashboards |
| **Streaming** | **Continuous** flow of events | Clickstream, IoT, logs |
| **Change Data Capture (CDC)** | Captures **inserts/updates/deletes** from databases | Keep lake/warehouse in sync with OLTP |
| **Full extract** | Complete copy of a dataset each run | Small dimensions, simple sources |
| **Incremental** | Only **new or changed** rows since last run | Large fact tables |

---

## 3. Collection Patterns

### 3.1 Pull-based (batch)

A job **pulls** data on a schedule:

- JDBC/ODBC to a database  
- REST API pagination  
- SFTP / cloud storage listing + download  

**Pros:** Simple to reason about; fits cron/Airflow.  
**Cons:** Latency bounded by schedule; load on source during extract.

### 3.2 Push-based (streaming)

Sources **push** events to a broker (Kafka, PUB/SUB, Kinesis):

- Producers send records to topics  
- Consumers (Flink, Spark Streaming) process downstream  

**Pros:** Low latency; scalable.  
**Cons:** Requires operational maturity (topics, schemas, monitoring).

### 3.3 Hybrid

- **Lambda:** Batch + stream paths for same data (often simplified over time).  
- **Kappa:** Stream-first; batch reprocessing from stream replay.  

---

## 4. Sources and Connectors (Recap)

| Source | Collection approach |
|--------|------------------------|
| OLTP databases | JDBC, bulk export, **CDC** (Debezium, native logs) |
| SaaS (Salesforce, etc.) | REST APIs, vendor connectors, Fivetran/Airbyte-style tools |
| Object storage | File arrival triggers, scheduled scans |
| Mobile / web apps | SDKs → events → Kafka or HTTP |
| IoT | MQTT → gateway → stream or batch |

---

## 5. Design Considerations

1. **Idempotency** – Re-running a job should not duplicate corrupt data (keys, dedupe).  
2. **Schema evolution** – New columns, nullable fields; Avro/JSON schema strategies.  
3. **Volume & rate** – Backpressure, partitioning, parallelism.  
4. **Failures** – Retries, dead-letter queues, alerting.  
5. **Ordering** – Event time vs processing time; watermarks in streams.  
6. **Legal / compliance** – Consent, regional restrictions before collection.  

---

## 6. Example: Conceptual Batch Pipeline

```
[Source DB] -- JDBC extract --> [Staging files / object storage] -- load --> [Bronze tables]
```

---

## 7. Example: Conceptual Streaming Pipeline

```
[App] -- produce --> [Kafka topic] -- consume --> [Stream processor] --> [Serving tables / lake]
```

---

## 8. Summary

- **Collection** = getting data **into** the platform reliably.  
- Choose **batch**, **stream**, or **CDC** based on latency and source capabilities.  
- Plan for **scale, failures, schema change, and compliance** from day one.

---

## Next module

→ [Data Storage](../03_data_storage/README.md)
