# Data Engineering Tutorials (All Modules)

Generated: 2026-04-08

---

# Introduction to Data Engineering – Full Notes (Module 1)

**Estimated duration:** 8 hours  

This document is the **single entry point** for Module 1. Detailed sections are split into separate files for easier navigation and printing.

---

## Table of Contents

1. [What is Data Engineering?](notes/01_what_is_data_engineering.md)  
2. [Data Lifecycle and Data Types](notes/02_data_lifecycle_and_data_types.md)  
3. [Data Sources and Data Formats](notes/03_data_sources_and_data_formats.md)  

---

## Module at a Glance

| Topic | Key ideas |
|-------|-----------|
| **What is Data Engineering?** | Building and operating **data pipelines** and **platforms** so data is **reliable, scalable, and usable** for analytics and ML. |
| **Data lifecycle & types** | Stages from **capture** to **archive**; **structured / semi-structured / unstructured**; **batch vs streaming**. |
| **Sources & formats** | **DBs, APIs, files, streams**; **CSV, JSON, Parquet, Avro** and when to use each. |

---

## Diagrams

All figures are **original SVG images** in [`images/`](images/). They render inline in VS Code, GitHub, and most Markdown viewers. File list:

| Image | Topic |
|-------|--------|
| `de_roles_flow.svg` | Sources → Data Engineering → consumers |
| `de_medallion_architecture.svg` | Ingestion → bronze/silver/gold → consumption |
| `data_lifecycle_linear.svg` | Lifecycle stages |
| `medallion_pipeline.svg` | Bronze → silver → gold |
| `data_structure_types.svg` | Structured / semi / unstructured |
| `batch_vs_streaming.svg` | Batch vs streaming |
| `data_sources_categories.svg` | Source categories |
| `formats_comparison.svg` | Row vs columnar vs schema formats |

---

## Examples (Code)

| File | Description |
|------|----------------|
| [examples/read_sample_formats.py](examples/read_sample_formats.py) | Minimal CSV + JSON parsing in Python |
| [examples/formats_quick_reference.md](examples/formats_quick_reference.md) | One-page format comparison |

---

## Suggested 8-Hour Agenda

| Hours | Activity |
|-------|----------|
| 1–2 | Read §1 + discuss roles (DE vs analyst vs DS); draw your org’s data flow |
| 3–4 | Read §2 + sketch lifecycle for one real dataset; batch vs stream examples |
| 5–6 | Read §2 (types & quality) + short quiz on structured vs unstructured |
| 7–8 | Read §3 + run `read_sample_formats.py`; discuss Parquet vs CSV for a BI use case |

---

## Extended curriculum

After this introduction, continue with:

- [Data Collection](../02_data_collection/README.md)  
- [Data Storage](../03_data_storage/README.md)  
- [Data Processing](../04_data_processing/README.md)  
- [Data Integration](../05_data_integration/README.md)  
- [Data Quality & Governance](../06_data_quality_governance/README.md)  
- [Data Security & Privacy](../07_data_security_privacy/README.md)  
- [Tools & Technologies](../08_tools_technologies/README.md)  

See **[TUTORIAL_INDEX.md](../TUTORIAL_INDEX.md)** for the full map.

---

*End of index document — open the linked note files for full explanations, diagrams, and tables.*


---

# What is Data Engineering?

> **Learning objectives:** Define data engineering; compare it to related roles; name core responsibilities and typical tools; relate to business value.

---

## Data Engineering - Introduction

### Overview
In data engineering, data processing and analysis are carried out with the help of high-performance computing. In computing, the data engineering approach is often called data flow programming. It represents computations as a directed graph, where nodes are operations and edges represent the flow of data. Implementations like incremental computing determine the efficiency of data processing.

Data engineering involves creating systems and tools to manage the access and flow of information. Here, data is accessible, well-maintained, and ready for analysis. Data engineers build and manage the data infrastructure, making it easier for data analysts and scientists to work with data.

Data engineering also involves developing, implementing, and maintaining systems that transform raw data into high-quality, reliable information. This information is used for various purposes, such as machine learning and analysis. Data engineering combines aspects of security, data management, DataOps, data architecture, and software engineering. A data engineering system makes the source available for use in analysis or machine learning.

### Data Storage Choices
Data is stored in a wide range of applications, and one key factor in deciding how to store data is its purpose. Data engineers optimize storage by compressing, archiving, and partitioning data.

Structured data often requires online transaction processing, for which databases are typically used. Relational databases with strong ACID guarantees and SQL queries were once common. NoSQL databases have gained popularity due to their ability to scale horizontally, even though they sacrifice ACID guarantees and reduce the object-relational mismatch.

When structured data needs analytical processing instead of transaction processing, data warehouses are typically used. They support large-scale data analysis and manage data flow from databases. Data engineers, business analysts, and data scientists access data warehouses using tools like SQL or business intelligence software.

### Data Engineering Tools
A data lake is a centralized repository that allows massive amounts of data, whether structured from relational databases or semi-structured, unstructured, or binary data, to be stored. This can be done through services available in the public cloud like Microsoft, Amazon, or Google.

If the data is less specified, then it is stored as files. Common options include:
- Object storage manages data using metadata, sometimes assigning a unique key to every file, such as a Universally Unique Identifier (UUID).
- Block storage divides data into equally sized chunks, which often correspond to hard drives or solid-state drives.
- File systems organize data hierarchically using nested folders.

Big data is popular and captures the interest of many companies. Often, companies use big data tools for small data problems, deploying complex systems for minimal data. This trend is driven by various marketing strategies for big data tools.

Data scientists usually create production data systems, but they often work inefficiently due to limited support and resources from data engineers. Data scientists should focus their time on analytics, machine learning, and experimentation. When data engineers handle the foundation tasks, they create a solid base that allows data scientists to excel in their roles.

## 1. Definition

**Data engineering** is the discipline of **designing, building, and operating** systems that:

- **Collect** data from many sources  
- **Store** it reliably and cost-effectively  
- **Transform** it into a **clean, consistent, usable** form  
- **Deliver** it to **analysts, data scientists, applications, and ML models** on time  

In short: data engineers make data **available, trustworthy, and scalable** for the rest of the organization.

---

## 2. Why Data Engineering Exists

| Problem | Without strong data engineering | With data engineering |
|--------|--------------------------------|------------------------|
| Data scattered everywhere | Manual exports, inconsistent reports | Central pipelines and governed datasets |
| Slow or failed analytics | Analysts wait or fix bad data | Reliable tables and SLAs |
| ML that never ships | Scientists stuck on plumbing | Feature stores, training data ready |
| Cost and risk | Duplicate storage, unclear lineage | Efficient storage, auditability |

---

## 3. Data Engineering vs Related Roles

![Data sources, Data Engineering, and consumers](01_Introduction/images/de_roles_flow.svg)

*Figure: Data flows from sources through data engineering to consumers.*

| Role | Primary focus | Typical outputs |
|------|----------------|-----------------|
| **Data engineer** | Reliable **pipelines**, **warehouses/lakes**, **quality**, **ops** | Tables, streams, datasets, infrastructure |
| **Data analyst** | **Questions**, **dashboards**, **reports** | Insights, KPIs, visualizations |
| **Data scientist** | **Models**, **experiments**, **statistics** | Models, analyses |
| **ML engineer** | **Serving**, **MLOps**, **production ML** | Deployed models, monitoring |
| **Software engineer** | **Applications** and **services** | Features, APIs (may produce data as side effect) |

**Overlap:** Everyone touches data sometimes; data engineers own the **platform and flow** of data end-to-end.

---

## 4. Core Responsibilities (Typical)

1. **Ingestion** – Batch jobs, CDC, streaming connectors, API pulls  
2. **Storage** – Data lakes, warehouses, lakehouses; partitioning; retention  
3. **Transformation** – Cleaning, joining, aggregations; dimensional modeling  
4. **Orchestration** – Scheduling, dependencies, retries, alerting  
5. **Quality** – Validation rules, monitoring, anomaly detection  
6. **Metadata & lineage** – Catalogs, documentation, impact analysis  
7. **Security & governance** – Access control, PII handling, compliance  
8. **Performance & cost** – Query tuning, right-sized clusters, storage tiers  

---

## 5. Typical Architecture (Conceptual)

![Ingestion layers through bronze, silver, gold to BI, DS, ML, and apps](01_Introduction/images/de_medallion_architecture.svg)

*Figure: Ingestion → storage layers (bronze / silver / gold) → consumption.*

Many teams use **medallion** or **bronze/silver/gold** naming: raw → cleaned → business-ready.

---

## 6. Skills Landscape (Introduction Level)

| Area | Examples |
|------|----------|
| **Programming** | Python, SQL, sometimes Scala/Java |
| **SQL** | Queries, window functions, modeling |
| **Data stores** | Relational DBs, warehouses (e.g. Snowflake, BigQuery), lakes (S3 + Parquet) |
| **Orchestration** | Airflow, Dagster, cloud schedulers |
| **Streaming** | Kafka, Flink, Spark Streaming (awareness) |
| **Formats** | CSV, JSON, Parquet, Avro |
| **Cloud** | AWS/GCP/Azure basics (storage, compute, IAM) |
| **Soft skills** | Working with stakeholders, documenting, on-call mindset |

---

## 7. Summary

- **Data engineering** = **reliable movement and refinement of data** at scale.  
- It **enables** analytics and ML by fixing **plumbing, quality, and scale** first.  
- It is **distinct** from analytics and DS but **collaborates** closely with them.

---

## Further Reading (Optional)

- *Fundamentals of Data Engineering* (Joe Reis & Matt Housley) – architecture and practice  
- Cloud provider **data engineering** learning paths (AWS, GCP, Azure)


---

# Data Lifecycle and Data Types

> **Learning objectives:** Describe stages of the data lifecycle; classify data by structure and velocity; relate types to storage and processing choices.

---

## 1. What is the Data Lifecycle?

The **data lifecycle** is the journey data takes from creation to archival or deletion. Data engineering implements **systems for each stage**.

### 1.1 High-level lifecycle

![Data lifecycle stages from generate to delete](01_Introduction/images/data_lifecycle_linear.svg)

*Figure: Typical stages from generation through archive and deletion.*

| Stage | Meaning | Engineering concern |
|-------|---------|------------------------|
| **Generate** | Data created by apps, sensors, users | Schemas, event design |
| **Collect / Ingest** | Move data into the platform | Connectors, frequency, errors |
| **Store** | Persist in lake/warehouse/DB | Format, partitioning, cost |
| **Process / Transform** | Clean, join, aggregate | Pipelines, idempotency, SLAs |
| **Use** | BI, ML, operational use | Access, performance, freshness |
| **Archive / Delete** | Retention, compliance | Lifecycle policies, legal holds |

---

## 2. Another View: Pipeline Stages (Medallion)

Common in lake/warehouse projects:

![Bronze to silver to gold pipeline](01_Introduction/images/medallion_pipeline.svg)

*Figure: Medallion stages — raw → cleaned → curated.*

- **Bronze:** As close to source as possible (append-only, audit trail).  
- **Silver:** Conformed, deduplicated, typed, joined across sources.  
- **Gold:** Business aggregates, metrics, star schemas for BI/ML.

---

## 3. Data Types by Structure

### 3.1 Structured data

- **Definition:** Fixed schema, rows and columns (tables).  
- **Examples:** Relational tables, most CSVs with stable headers.  
- **Pros:** Easy to query with SQL; mature tooling.  
- **Cons:** Schema changes need migration or evolution strategy.

### 3.2 Semi-structured data

- **Definition:** Self-describing or flexible schema (nested, optional fields).  
- **Examples:** JSON, XML, many NoSQL documents.  
- **Pros:** Flexible for evolving APIs and events.  
- **Cons:** Harder to query without flattening or semi-structured SQL extensions.

### 3.3 Unstructured data

- **Definition:** No inherent tabular schema.  
- **Examples:** Text, images, audio, video, PDFs, free-form logs.  
- **Pros:** Captures rich real-world information.  
- **Cons:** Needs NLP, OCR, or metadata extraction for analytics.

![Structured, semi-structured, and unstructured data](01_Introduction/images/data_structure_types.svg)

*Figure: Three common structural categories.*

---

## 4. Data Types by Velocity (How Fast It Arrives)

| Type | Description | Examples | Typical processing |
|------|-------------|----------|---------------------|
| **Batch** | Data arrives in **chunks** on a schedule | Daily exports, hourly snapshots | Scheduled ETL, Spark batch |
| **Streaming / Near real-time** | **Continuous** events | Clickstream, IoT, logs | Kafka + Flink, micro-batches |
| **Real-time (strict)** | **Low latency** required | Fraud detection, live dashboards | Stream processing, specialized stores |

**Lambda / Kappa** architectures are patterns for combining batch and stream (introductory awareness is enough here).

---

## 5. Logical Data Types (In Databases and Files)

When we say “data type” in engineering, we often mean **column types**:

| Family | Examples | Notes |
|--------|----------|--------|
| **Numeric** | INTEGER, BIGINT, FLOAT, DECIMAL | Precision matters for money (use DECIMAL). |
| **String / text** | VARCHAR, STRING | Length limits, encoding (UTF-8). |
| **Boolean** | TRUE/FALSE | Watch for NULL vs false. |
| **Datetime** | TIMESTAMP, DATE, TIME | Time zones are critical (store UTC + TZ). |
| **Binary** | BYTES, BLOB | Images, serialized objects. |
| **Complex** | ARRAY, MAP, STRUCT | Common in big data engines (Spark, BigQuery). |

---

## 6. Data Quality Dimensions (Brief)

Lifecycle and **types** connect to **quality**:

- **Completeness** – Missing values?  
- **Accuracy** – Matches reality?  
- **Consistency** – Same meaning across systems?  
- **Timeliness** – Fresh enough for the use case?  
- **Uniqueness** – Duplicates controlled?  
- **Validity** – Conforms to rules and types?  

Data engineers often implement **checks** at Silver/Gold stages.

---

## 7. Summary

- **Lifecycle:** generate → ingest → store → transform → use → archive/delete.  
- **By structure:** structured vs semi-structured vs unstructured.  
- **By velocity:** batch vs streaming vs real-time.  
- **Logical types** and **quality dimensions** guide how you store and validate data.

---

## Diagram: Batch vs Streaming (Conceptual)

![Batch processing vs streaming pipelines](01_Introduction/images/batch_vs_streaming.svg)

*Figure: Batch (scheduled jobs) vs streaming (continuous events).*


---

# Data Sources and Data Formats

> **Learning objectives:** List common data sources and how pipelines connect to them; compare file and serialization formats; choose formats for analytics vs interchange.

---

## 1. Data Sources (Where Data Comes From)

### 1.1 Categories

![Categories of data sources](01_Introduction/images/data_sources_categories.svg)

*Figure: Common source groups — databases, applications, files & streams, external.*

---

## 2. Common Source Types (Detail)

| Source type | Examples | Typical access |
|-------------|----------|----------------|
| **Relational OLTP** | PostgreSQL, MySQL, SQL Server | JDBC, replication, CDC |
| **Data warehouse** | Snowflake, BigQuery, Redshift | SQL, ELT tools, native connectors |
| **NoSQL** | MongoDB, Cassandra, DynamoDB | APIs, CDC, batch export |
| **Object storage** | S3, ADLS, GCS | Files (CSV, Parquet, JSON lines) |
| **SaaS** | Salesforce, HubSpot | REST APIs, managed connectors |
| **Logs & telemetry** | App logs, clickstream | Agents → Kafka / object storage |
| **IoT** | Sensors | MQTT → gateway → stream or batch |

**CDC (Change Data Capture):** Captures **inserts/updates/deletes** from databases into the lake/warehouse with low latency—common in modern data engineering.

---

## 3. Data Formats (How Data is Serialized)

Formats affect **size**, **speed**, **schema evolution**, and **tool compatibility**.

### 3.1 Text / row-oriented

| Format | Pros | Cons | Typical use |
|--------|------|------|-------------|
| **CSV** | Human-readable, universal | No standard types; quoting issues; poor compression | Simple exports, spreadsheets |
| **JSON** | Flexible, web-native | Verbose; nested data can be heavy | APIs, configs, semi-structured events |
| **JSON Lines (JSONL)** | One JSON object per line | Easier to stream than one big array | Logs, NDJSON ingestion |

### 3.2 Columnar (analytics-optimized)

| Format | Pros | Cons | Typical use |
|--------|------|------|-------------|
| **Parquet** | Columnar, compressed, schema embedded | Not human-readable in raw form | **Data lakes, warehouses, Spark** |
| **ORC** | Columnar, good for Hive | Less universal outside Hadoop ecosystem | Hive, some on-prem lakes |

**Rule of thumb:** For **large analytical** tables, **Parquet** (or native warehouse format) is preferred over CSV.

### 3.3 Row-based binary with schema

| Format | Pros | Cons | Typical use |
|--------|------|------|-------------|
| **Avro** | Compact, **schema evolution**, good for Kafka | Binary | Streaming pipelines, registry-based contracts |
| **Protocol Buffers** | Compact, cross-language | Needs codegen | gRPC, internal services |

---

## 4. Comparing Formats (Conceptual)

![Row-oriented, columnar, and schema-evolution format groups](01_Introduction/images/formats_comparison.svg)

*Figure: Typical groupings — row-oriented (CSV, JSON), columnar (Parquet, ORC), schema evolution (Avro, Protobuf).*

- **Row-oriented:** Good for **single-row** reads/writes (OLTP, APIs).  
- **Columnar:** Good for **aggregations and scans** (analytics).  
- **Avro:** Good for **streaming** with **schema registry**.

---

## 5. Choosing a Format (Decision Hints)

| Scenario | Suggested direction |
|----------|---------------------|
| Exchange with humans / Excel | CSV (with care), or Parquet + BI tool |
| REST API payload | JSON |
| Data lake “bronze” from apps | JSON/JSONL or Avro in Kafka |
| Data lake “silver/gold” for SQL/Spark | **Parquet** |
| Kafka topics with evolving schema | **Avro** + Schema Registry (common pattern) |
| Long-term archival, compliance | Org-specific; often compressed Parquet + encryption |

---

## 6. Compression (Often Paired with Formats)

| Codec | Notes |
|-------|--------|
| **Snappy, LZ4** | Fast compress/decompress; common default with Parquet |
| **Gzip** | Higher compression; slower—common for CSV/JSON in object storage |
| **Zstandard (zstd)** | Good balance; increasingly popular |

---

## 7. Example: Same Record, Different Packaging (Illustrative)

**CSV (header + row):**
```text
id,name,price
1,Apple,1.50
```

**JSON:**
```json
{"id": 1, "name": "Apple", "price": 1.5}
```

**Parquet:** Binary columnar file—not meant to be read as text; schema is stored inside the file.

---

## 8. Summary

- **Sources** span databases, SaaS, files, streams, and partners—access patterns include batch, API, and CDC.  
- **Formats** trade off readability, size, analytics performance, and streaming fit.  
- **Parquet** is the default choice for **analytics** on lakes; **JSON** for **APIs**; **Avro** often for **Kafka** with schemas.

---

## Hands-on (See `examples/`)

- `read_sample_formats.py` – Reading CSV and JSON in Python (conceptual).  
- `formats_comparison.md` – Quick reference table (optional).


---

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


---

# Data Engineering – Data Storage

> **Goal:** Understand how and where data is persisted—databases, data lakes, warehouses, formats, and layout for performance and cost.

---

## Data Engineering - Data Storage

### Overview
There are two types of digital information: input and output data. Users provide the input data, while computers generate the output data. The CPU requires user input to perform computations and produce outputs.

Users once had to manually enter data into computers, which was time-consuming and inefficient. To address this, random access memory (RAM) was used as a short-term solution. RAM has limited storage capacity and retention. Read-only memory (ROM), which can only be read, is used to control the computer's basic functions.

Despite advancements in computer memory with the development of dynamic RAM (DRAM) and synchronous DRAM (SDRAM), these technologies are still limited by cost, space, and memory retention. When a computer is powered off, RAM loses its data.

With data storage, users can save data on a device, ensuring it is retained even if the computer powers down. Instead of manually entering data, users can instruct the computer to retrieve information from storage devices. Computers can read data from various sources and save it to the same or different storage locations. Additionally, users can share data with others.

### Relational Databases
A relational database is a collection of information that organizes data into predefined relationships. Data is stored in one or more tables with rows and columns, making it easy to understand how different data structures relate to each other. Relationships are logical connections between tables, established based on their interactions.

Here's a simple example of two tables a small business might use to process orders for its products. The first table is a customer's information table, where each record includes the customer's name, billing information, address, phone number, and other contact details. Each piece of information is in its own column and the database assigns a unique ID to each row. In the second table, the customer order table, each record includes the ID of the customer who placed the order, the product ordered, the quantity, the selected size and color, and so on, but not the customer's name or contact information.

The relational model separates logical data structures from physical storage structures. This allows database administrators to manage physical storage without affecting data access.

Separation also applies to database operations. Logical operations specify the content, while physical operations determine how to access and retrieve the data.

To maintain data accuracy and accessibility, relational databases follow integrity rules. For instance, one rule might prevent duplicate rows in a table to avoid inconsistent data.

### NoSQL Databases
NoSQL databases are designed to handle large volumes of unstructured and semi-structured data. Unlike traditional relational databases with predefined schemas, NoSQL databases use flexible data models that can adapt to changes and scale horizontally to manage increasing data volumes. This is classified into four main categories:

- Key-value stores
- Column-family stores
- Graph databases
- Document databases

NoSQL databases are often used in applications that handle high volumes of data such as social media, gaming, and e-commerce, where real-time processing and analysis are difficult. They are also used in other applications such as content management systems and document management.

## 1. What Is Data Storage in Data Engineering?

**Data storage** is the layer where ingested data **lives** until it is processed, queried, or archived. Engineers choose **systems** and **formats** based on access patterns, query types, cost, and governance.

---

## 2. Major Storage Categories

| Category | Examples | Typical use |
|----------|----------|-------------|
| **OLTP databases** | PostgreSQL, MySQL | Applications, operational systems |
| **Data warehouses** | Snowflake, BigQuery, Redshift, Databricks SQL | Analytics, BI, structured reporting |
| **Data lakes** | S3 + Parquet, ADLS, GCS | Raw and curated data at scale, ML |
| **Lakehouse** | Delta Lake, Iceberg, Hudi | ACID tables on lake storage |
| **NoSQL** | MongoDB, Cassandra, DynamoDB | Flexible schema, high throughput |
| **Object storage** | S3, Azure Blob, GCS | Files, backups, lake backbone |
| **Search / analytics** | Elasticsearch, OpenSearch | Search, log analytics |

---

## 3. Warehouse vs Lake (Conceptual)

| Aspect | Data warehouse | Data lake |
|--------|----------------|-----------|
| **Schema** | Structured / modeled | Often schema-on-read for raw |
| **Workload** | SQL analytics, BI | Diverse: SQL, Spark, ML |
| **Governance** | Strong (usually) | Must be designed in |
| **Cost model** | Compute + storage | Cheap storage; pay for processing |

---

## 4. File Formats (Analytics)

| Format | Notes |
|--------|--------|
| **Parquet** | Columnar, compressed—default for **lake analytics** |
| **ORC** | Columnar, common in Hive ecosystems |
| **CSV** | Human-readable; poor for large analytics |
| **JSON / JSONL** | Flexible; verbose |
| **Avro** | Row-based binary with schema—common with **Kafka** |

---

## 5. Partitioning and Layout

- **Partition** large tables by **date**, **region**, or other high-cardinality filters to **prune** scans.  
- **Avoid** too many small files (small-file problem)—use compaction jobs.  
- **Bucketing** (Hive/Spark) distributes by hash for joins—use when appropriate.  

---

## 6. Tiers and Lifecycle

- **Hot** – Frequent access, SSD or premium tier.  
- **Warm** – Standard object storage.  
- **Cold / Archive** – Glacier, Archive tier for compliance and cost.  

**Lifecycle policies** auto-move or delete objects after N days (subject to policy).

---

## 7. Summary

- Match **storage** to **query patterns** (SQL warehouse vs flexible lake).  
- Use **columnar formats** (e.g. Parquet) for large analytical datasets.  
- **Partition**, **compress**, and apply **lifecycle** rules for cost and performance.

---

## Next module

→ [Data Processing](../04_data_processing/README.md)


---

# Data Engineering – Data Processing

> **Goal:** Understand how raw data is transformed into curated datasets—ETL/ELT, batch and stream processing, and idempotent design.

---

## Data Engineering - Data Processing

### Overview
Raw data is not useful until it is processed into usable information. Data processing involves collecting, sorting, analyzing, and then presenting raw data in a readable format. This process is typically carried out by data scientists and data engineers.

Data processing is a crucial process for organizations to develop better business strategies and gain more competitive advantage. By converting data into formats like charts, graphs, and documents, employees can easily access the information.

### Stages of Data Processing
Data processing involves various stages to transform raw data into meaningful information:

1. Collection: Gather raw data from various sources such as databases and sensors.
2. Preparation: Organize, clean, and format raw data. Irrelevant information is filtered out, errors are corrected, and data is structured for efficient analysis in later stages.
3. Input: Enter the prepared data into a computer system. This can be done automatically or manually, depending on the data type and the system used.
4. Data output: Present results in a comprehensible format, including reports, graphs, charts, and other visual representations that support decision making.

### Types of Data Processing
Here are five types of data processing:

- Automatic data processing (ADP) uses computers and software to automate tasks such as batch processing and real-time processing, managing large amounts of data efficiently with minimal human involvement.
- Real-time data processing handles data as soon as it is generated. It is essential for time-sensitive applications and is commonly used in financial transactions and monitoring systems.
- Electronic data processing uses computers to process and analyze data, improving speed and accuracy over manual and mechanical methods.
- Manual data processing involves humans processing data without machines or electronic devices. This includes tasks like manual calculations, recording, and sorting.
- Mechanical data processing uses devices like punch cards and mechanical calculators and is slower than electronic methods.

### The Future of Data Processing
The evolution of data processing is moving toward a future where analytics is central. Traditionally, data processing involved organizing and manipulating data for various uses. Now, the focus is shifting to extracting meaningful insights, patterns, and knowledge from data. Organizations are recognizing the value in not just managing data but using it strategically. The future of data processing integrates advanced analytics, machine learning, and artificial intelligence to derive insights and support informed decision making.

## 1. What Is Data Processing?

**Data processing** is the application of **transformations** to data: cleaning, joining, aggregating, enriching, and validating so downstream users (BI, ML, apps) get **trusted, usable** datasets.

---

## 2. ETL vs ELT

| Approach | Order | When common |
|----------|--------|-------------|
| **ETL** | **Extract** → **Transform** (outside warehouse) → **Load** | Legacy, heavy transforms before warehouse |
| **ELT** | **Extract** → **Load** raw → **Transform** **inside** warehouse (SQL) | Cloud warehouses with SQL scale; push compute to data |

Modern stacks often **land raw** then **transform in SQL** (ELT) or **Spark** on the lake.

---

## 3. Batch Processing

- **Scheduled jobs** (hourly, daily) read inputs → produce outputs.  
- Tools: **Apache Spark** (batch), **dbt** (SQL transforms), **Hive**, **Pandas** (small data).  
- **Idempotent** jobs: same inputs + logic → same outputs; safe to rerun.  

---

## 4. Stream Processing

- **Continuous** processing of event streams.  
- Tools: **Apache Flink**, **Kafka Streams**, **Spark Structured Streaming**.  
- Concepts: **windows** (tumbling, sliding), **watermarks**, **state**.  

---

## 5. Transformation Types

| Type | Examples |
|------|----------|
| **Cleansing** | Trim, type casting, null handling |
| **Deduplication** | By key, by window |
| **Joins** | Enrich events with dimensions |
| **Aggregations** | Sums, counts, sessionization |
| **Slowly changing dimensions** | Type 1/2 in dimensional modeling |
| **Feature engineering** | For ML (often in batch or stream) |

---

## 6. Data Quality in Processing

Embed validation in pipelines:

- **Constraints** (not null, unique, range)  
- **Anomaly detection** (volume spikes, null rate)  
- **Reconciliation** (source totals vs target totals)  

---

## 7. Summary

- **Processing** turns **raw** into **business-ready** data.  
- Choose **batch**, **stream**, or **both** based on latency needs.  
- Prefer **idempotent**, **tested** transforms with **quality checks** built in.

---

## Next module

→ [Data Integration](../05_data_integration/README.md)


---

# Data Engineering – Data Integration

> **Goal:** Understand how data from multiple systems is combined into a coherent view—schemas, keys, APIs, and master data concepts.

---

## Data Engineering - Data Integration

### Overview
Data integration is the process of combining data from multiple sources to provide a unified view. It ensures that data is accurate, consistent, and accessible across the organization. This process is important for businesses to make informed decisions based on comprehensive data analysis.

### Types of Data Integration
There are several methods of data integration, each suited to different use cases.

- Manual data integration: Manually collecting and combining data from various sources. This is simple but time-consuming and prone to errors. Example: Exporting data from different databases into Excel and manually combining them.
- Middleware data integration: Middleware acts as a bridge between systems so they can communicate and share data without manual intervention. Example: Using an ETL tool to automate extraction, transformation, and loading.
- Data warehousing: Data from various sources is extracted, transformed, and loaded into a central repository for systematic querying and analysis. Example: Combining sales, marketing, and customer data into a data warehouse.
- Application-based integration: Applications integrate and synchronize data between systems in real time. Example: CRM software integrating with email marketing tools to sync customer data.

### Key Components of Data Integration
A well-structured data integration has several key components.

- Data sources: Databases, files, APIs, and IoT devices. Example: Sales data from an e-commerce database, customer feedback from a CRM system, and marketing data from social media APIs.
- Data transformation: Cleaning, normalizing, and enriching data to fit a common format. Example: Converting date formats, removing duplicates, and filling missing values.
- Data loading: Loading transformed data into the target system, such as a data warehouse or database. Example: Loading cleaned sales data into a centralized warehouse.
- Data quality: Validating and cleansing data to eliminate errors and inconsistencies. Example: Checking for missing values and validating data against business rules.

### Data Integration Techniques
Various techniques are used to integrate data effectively.

- ETL (Extract, Transform, Load): Extract data from sources, transform it, and load it into the target system. Example: Standardizing customer addresses before loading into a warehouse.
- ELT (Extract, Load, Transform): Load raw data into the target system and transform it there. Example: Loading raw log data into a data lake and using SQL to transform and analyze it.
- Data virtualization: Provide a unified view without moving data by creating a virtual data layer. Example: Querying multiple databases as if they were a single database.

### Tools and Technologies for Data Integration
Tools can simplify the data integration process.

- ETL tools: Automate extract, transform, and load processes. Example: Talend, Apache NiFi, and Informatica.
- Data warehousing solutions: Provide a central repository for integrated data and analysis. Example: Amazon Redshift, Google BigQuery, and Snowflake.
- Data virtualization tools: Create a virtual data layer for real-time access to integrated data. Example: Denodo, IBM Data Virtualization, and Red Hat JBoss Data Virtualization.

### Best Practices for Data Integration
To ensure successful data integration, follow these practices.

- Define clear objectives: Improve data accuracy, enhance decision making, or streamline operations. Example: Integrate sales and customer data for better insights.
- Choose the right tools: Consider data volume, complexity, and real-time requirements. Example: Use an ETL tool for batch processing and a data virtualization tool for real-time access.
- Ensure data quality: Implement checks for accuracy and consistency. Example: Validate duplicates and missing values.
- Maintain data security: Ensure processes comply with data security and privacy regulations. Example: Encrypt data during transfer and comply with GDPR.
- Monitor and optimize: Regularly monitor processes and optimize for performance. Example: Use monitoring tools to identify bottlenecks.

### Challenges in Data Integration
Data integration can present several challenges.

- Data silos: Data stored in isolated systems can be difficult to integrate, leading to incomplete or inconsistent data views. Example: Departments using separate databases without a unified strategy.
- Data quality issues: Poor data quality can lead to inaccurate analysis and decision making. Example: Inconsistent formats and duplicate records.
- Complex data transformation: Converting data from various formats and structures to a common format can be time-consuming and require specialized skills.
- Scalability: Integrating large volumes of data from multiple sources requires scalable solutions. Example: High-frequency transactional data from e-commerce and financial systems.

## 1. What Is Data Integration?

**Data integration** is the process of **combining data** from disparate sources so users and systems see a **consistent**, **unified** picture—across applications, regions, and business units.

---

## 2. Why It Is Hard

- **Different schemas** (column names, types, granularity)  
- **No single natural key** across systems  
- **Temporal mismatch** (snapshots at different times)  
- **Semantic drift** (same word, different meaning)  

---

## 3. Integration Patterns

| Pattern | Description |
|---------|-------------|
| **Consolidation** | Copy all sources into one platform (lake/warehouse) then join in SQL/Spark |
| **Federation** | Query across systems without moving all data (virtual) |
| **API / event integration** | Services exchange data via REST/events in real time |
| **Master Data Management (MDM)** | Golden record for customers, products, locations |

---

## 4. Keys and Identity

- **Surrogate keys** – System-generated IDs in the warehouse (often integers).  
- **Natural keys** – Business identifiers (email, SKU)—can change.  
- **Crosswalk / mapping tables** – Link source ID ↔ canonical ID.  

---

## 5. Schema Alignment

- **Canonical model** – Target schema for integrated data.  
- **Mapping / ETL rules** – Source A.column → Target X.column.  
- **Versioning** – When sources change schema, document and migrate.  

---

## 6. APIs and Real-Time Integration

- **REST/GraphQL** – Pull or push from SaaS.  
- **Events** – Same event consumed by multiple services (loose coupling).  
- **Idempotency keys** – Avoid duplicate side effects when retrying.  

---

## 7. Summary

- **Integration** = **unify** heterogeneous data for analytics and operations.  
- Invest in **keys**, **canonical schemas**, and **documentation** of mappings.  
- **MDM** and **event-driven** patterns scale with organizational complexity.

---

## Next module

→ [Data Quality & Governance](../06_data_quality_governance/README.md)


---

# Data Engineering – Data Quality & Governance

> **Goal:** Understand how organizations keep data **fit for use** and **managed** under policy—quality dimensions, catalogs, lineage, and stewardship.

---

## Data Engineering - Data Quality and Governance

### Overview
Data quality refers to the condition of data based on factors like accuracy, completeness, reliability, and relevance. Data governance involves managing data availability, usability, integrity, and security within an organization.

### Importance of Data Quality
High-quality data is essential for accurate analysis and decision making. Poor data quality can lead to incorrect conclusions and costly mistakes. Ensuring data accuracy, consistency, and completeness helps organizations make better decisions and achieve their goals.

- Business decision making: Accurate data supports better decisions, leading to improved performance and competitiveness. When data is accurate and complete, businesses can trust the insights obtained from it.
- Customer satisfaction: High-quality data ensures customer interactions are based on accurate information, improving satisfaction and loyalty.
- Regulatory compliance: Maintaining high data quality helps organizations comply with regulations and avoid legal penalties.

### Dimensions of Data Quality
Data quality is evaluated based on several dimensions.

- Accuracy: Data correctly represents the real-world entity it describes.
- Completeness: All required data is present.
- Consistency: Data does not contradict itself within or across systems.
- Timeliness: Data is up to date and available when needed.
- Validity: Data is in the correct format and within acceptable ranges.
- Uniqueness: Each record is distinct and not duplicated.

### Data Quality Management
Managing data quality involves practices and tools to maintain high standards.

- Data profiling: Examine data content and structure to identify issues. Example: Checking for missing values and inconsistencies.
- Data cleaning: Correct errors and remove inconsistencies. Example: Removing duplicates and correcting misspellings.
- Data validation: Ensure data meets predefined rules and standards. Example: Validating email formats.
- Data monitoring: Continuously check data quality and identify issues as they arise. Example: Automated scripts that monitor anomalies.

### Introduction to Data Governance
Data governance is the framework of policies and procedures that ensure data is managed effectively throughout its lifecycle. Implementing data governance ensures data is used responsibly and meets compliance requirements.

### Components of Data Governance
Effective data governance involves several key components.

- Data governance framework: Policies, procedures, and standards for managing data. Example: Defining roles and responsibilities and establishing data quality standards.
- Data stewardship: Stewards manage and oversee data assets. Example: A steward ensures customer data is accurate, complete, and secure.
- Data policies: Rules and guidelines for data usage, management, and protection.
- Data standards: Consistent definitions and formats for data. Example: Standardizing date formats across the organization.
- Data privacy: Protect personal and sensitive information. Example: Encryption and access controls.
- Data security: Protect data from unauthorized access and breaches. Example: Firewalls, encryption, and access controls.

### Data Governance Practices
Implementing effective data governance involves best practices.

- Establish a data governance team: Create a team with representatives from IT, compliance, and business units.
- Define clear roles and responsibilities: Assign a data steward to each major data domain.
- Implement data governance tools: Use tools such as data catalogs to document and manage data assets.
- Ensure compliance: Adhere to relevant regulations and standards, such as GDPR.
- Continuous improvement: Review and improve governance practices through audits and feedback.

### Challenges in Data Quality and Governance
Organizations may face several challenges.

- Data silos: Data stored in isolated systems can be difficult to manage and integrate.
- Lack of resources: Limited budget and staff for data management initiatives.
- Resistance to change: Staff reluctance to adopt new policies and tools.
- Complex data environments: Integrating data from on-premises systems, cloud services, and external partners.
- Ensuring data privacy and security: Protecting data in an era of increasing cyber threats.

## 1. Data Quality (DQ)

**Data quality** means data is **fit for its intended purpose**—accurate, complete, consistent, and timely enough for decisions.

### 1.1 Common dimensions

| Dimension | Question |
|-----------|----------|
| **Accuracy** | Does it reflect reality? |
| **Completeness** | Are required fields present? |
| **Consistency** | Same meaning across systems? |
| **Timeliness** | Fresh enough for the use case? |
| **Uniqueness** | Duplicate records controlled? |
| **Validity** | Conforms to format and business rules? |

### 1.2 Implementing DQ in pipelines

- **Declarative checks** (Great Expectations, dbt tests, SQL assertions)  
- **Monitoring** – dashboards on null rates, row counts, distributions  
- **Quarantine** – bad records to a side table or DLQ for inspection  

---

## 2. Data Governance

**Data governance** is the **set of policies, roles, and processes** that ensure data is **managed as an asset**: known, trusted, secure, and compliant.

### 2.1 Pillars

| Pillar | Includes |
|--------|----------|
| **Metadata** | Definitions, owners, business glossary |
| **Catalog** | Searchable inventory of datasets (e.g. DataHub, Collibra, Atlas) |
| **Lineage** | Where data came from and where it flows |
| **Access control** | Who can read/write what (RBAC, ABAC) |
| **Stewardship** | Data owners and stewards per domain |
| **Compliance** | GDPR, HIPAA, SOC2—retention, consent, audit |

---

## 3. Lineage

- **Upstream** – sources and transforms feeding a table.  
- **Downstream** – dashboards, models, reports relying on a table.  
- **Impact analysis** – “If this column changes, what breaks?”  

Tools: open-source (OpenLineage, Marquez) + commercial platforms.

---

## 4. Business Glossary

- **Terms** defined in business language (e.g. “active customer”).  
- **Technical mapping** to columns and tables.  
- Reduces **misinterpretation** across teams.

---

## 5. Summary

- **Quality** = measurable dimensions + **automated checks** + **monitoring**.  
- **Governance** = **policy + people + tools** (catalog, lineage, stewardship).  
- Together they support **trust** and **compliance** at scale.

---

## Next module

→ [Data Security & Privacy](../07_data_security_privacy/README.md)


---

# Data Engineering – Data Security & Privacy

> **Goal:** Understand how to protect data in motion and at rest, control access, and respect privacy regulations—without blocking legitimate analytics.

---

## Data Engineering - Data Security and Privacy

### Understanding Data Security
Data security refers to the practices and technologies used to protect data from unauthorized access, corruption, or theft. It ensures that only authorized individuals can access sensitive information.

Think of data security as a locked safe. You can store valuable items inside, but only someone with the right key can access it. Similarly, data security uses passwords, encryption, and access controls to keep data safe.

### Types of Data Security
There are several methods organizations use to protect their data.

- Encryption: Converts data into a coded format that can only be read by someone with the key. Example: Sending a secret message using a code only you and your friend understand.
- Access control: Ensures only authorized users can access specific data, often based on roles. Example: Teachers can access students grades, while students can only view their own grades.
- Backup and recovery: Creates copies of data and restores them in case of loss or corruption. Example: Restoring a document after a computer crash.

### Data Privacy
Data privacy focuses on how personal data is collected, stored, and used. It ensures that individuals rights over their data are respected and handled responsibly.

Data privacy is like a diary. You might write your thoughts in it, but you would not want anyone else to read it without your permission. Similarly, individuals should have control over who can access their personal data.

### Importance of Data Privacy
Data privacy is crucial for several reasons.

- Building trust: Responsible handling of personal data builds trust with customers. Example: A bank that guarantees financial information is secure.
- Legal compliance: Laws such as GDPR require businesses to protect personal data and inform individuals about how it is used.
- Data breaches: Unauthorized access to sensitive data can lead to identity theft, financial loss, and damage to reputation.

### Preventing Data Breaches
Organizations can take several measures to prevent data breaches.

- Regular security audits: Identify vulnerabilities and strengthen defenses. Example: Routine security check-ups.
- Employee training: Teach staff best practices and how to recognize threats. Example: Training employees is like teaching kids about road safety.
- Strong password policies: Use strong, unique passwords and multi-factor authentication for extra security. Example: A strong lock plus a second lock.
- Data anonymization: Remove personally identifiable information to prevent easy identification. Example: Removing names and contact details from survey responses.

### Data Governance
Data governance refers to the overall management of data availability, usability, integrity, and security within an organization. It involves policies and standards that ensure data is handled appropriately.

Think of data governance as a set of rules for playing a game. These rules ensure that everyone plays fairly and respects each other's turns. In data management, governance ensures that everyone follows the rules for using data safely and responsibly.

## 1. Security vs Privacy

| Term | Focus |
|------|--------|
| **Security** | Confidentiality, integrity, availability—**who can access** and **whether data is tampered with**. |
| **Privacy** | **Individuals’ rights** about their personal data—collection, use, retention, deletion. |

Data engineers implement **technical controls** for both.

---

## 2. Core Security Controls

| Control | Examples |
|---------|----------|
| **Authentication** | SSO, IAM users, service accounts |
| **Authorization** | RBAC, row/column-level security in warehouses |
| **Encryption at rest** | KMS-managed keys for S3, databases |
| **Encryption in transit** | TLS for APIs, JDBC, Kafka |
| **Network** | VPCs, private endpoints, firewalls |
| **Secrets** | Vault, cloud secret managers—never hardcode keys |
| **Audit logs** | Who accessed what, when |

---

## 3. Personally Identifiable Information (PII)

- **PII** – Data that identifies a person (name, email, ID, IP in some contexts).  
- **Sensitive PII** – Health, financial, biometric—often stricter rules.  

**Techniques:**

- **Minimize** collection  
- **Tokenization** – Replace with reversible tokens where needed  
- **Masking** – Show partial data (e.g. `****1234`)  
- **Pseudonymization** – Replace identifier with a stable fake ID  
- **Aggregation** – Release only statistics at safe granularity  

---

## 4. Regulations (Awareness)

| Regulation | Region / scope | Themes |
|------------|------------------|--------|
| **GDPR** | EU | Consent, right to erasure, portability, DPA |
| **CCPA / CPRA** | California | Disclosure, opt-out, deletion |
| **HIPAA** | US healthcare | PHI safeguards |
| **Industry** | PCI-DSS for payments | Cardholder data |

**Note:** Engineers are not lawyers—always involve **legal/compliance** for interpretation.

---

## 5. Security in Pipelines

- **Least privilege** – Jobs use dedicated service accounts with minimal permissions.  
- **Separate** environments (dev/stage/prod); no production secrets in dev.  
- **Scan** dependencies and images for vulnerabilities.  
- **Classify** datasets (public, internal, confidential, restricted).  

---

## 6. Summary

- Apply **defense in depth**: identity, network, encryption, secrets, audit.  
- Treat **PII** with **purpose limitation** and **technical controls**.  
- Align with **organizational policy** and **regulatory** requirements.

---

## Next module

→ [Tools & Technologies](../08_tools_technologies/README.md)


---

# Data Engineering – Tools & Technologies

> **Goal:** Map the **ecosystem** of languages, platforms, and products data engineers use—and how they fit together in a modern stack.

---

## 1. Programming & Query

| Tool / skill | Role |
|--------------|------|
| **SQL** | Essential—warehouses, Spark SQL, transformations |
| **Python** | Pipelines, APIs, Spark/PySpark, orchestration SDKs |
| **Scala / Java** | Spark JVM, Kafka, performance-sensitive systems |
| **Bash** | Scripting, automation, containers |

---

## 2. Orchestration & Workflow

| Tool | Notes |
|------|--------|
| **Apache Airflow** | DAG-based scheduling; Python-native; widely used |
| **Dagster, Prefect** | Modern alternatives; strong typing and testing |
| **Cloud-native** | AWS Step Functions, GCP Composer, Azure Data Factory |

---

## 3. Big Data Processing

| Tool | Notes |
|------|--------|
| **Apache Spark** | Batch, streaming, SQL, large-scale transforms |
| **Apache Flink** | Stream processing, low latency |
| **dbt** | SQL transforms in warehouse; tests, documentation |

---

## 4. Streaming & Messaging

| Tool | Notes |
|------|--------|
| **Apache Kafka** | Durable log, pub/sub, streaming backbone |
| **Kafka Connect** | Connectors to DBs, S3, etc. |
| **Pulsar, AWS Kinesis** | Alternatives in cloud |

---

## 5. Storage & Catalogs

| Tool | Notes |
|------|--------|
| **Cloud object storage** | S3, GCS, ADLS—lake foundation |
| **Snowflake / BigQuery / Redshift** | Managed warehouses |
| **Delta Lake / Iceberg / Hudi** | Lakehouse table formats |
| **Apache Hive / Metastore** | Legacy metadata; still common |

---

## 6. Data Quality & Observability

| Tool | Notes |
|------|--------|
| **Great Expectations / dbt tests** | Declarative checks |
| **Monte Carlo, Datafold** | Commercial data observability |

---

## 7. Infrastructure & DevOps

| Tool | Notes |
|------|--------|
| **Docker / Kubernetes** | Packaging and running workloads |
| **Terraform** | Infrastructure as code |
| **CI/CD** | GitHub Actions, GitLab—test pipelines before deploy |

---

## 8. How a Stack Fits Together (Example)

```
[Sources] → [Ingest: Kafka / Airbyte / CDC] → [Lake: S3 + Parquet]
    → [Spark / dbt transforms] → [Warehouse: Snowflake]
    → [BI: Tableau / Looker] + [ML features]
```

**Airflow** orchestrates batch jobs; **Kafka** streams events; **Spark** processes large volumes; **dbt** models SQL in the warehouse.

---

## 9. Summary

- No single tool wins—**choose** for **latency, scale, team skills, and cost**.  
- **SQL + Python + Spark + cloud** is a common backbone.  
- **Orchestration** and **observability** are as important as raw processing power.

---

## End of core tutorial series

→ Return to [HOME](../HOME.md) or [Tutorial index](../TUTORIAL_INDEX.md)


---
