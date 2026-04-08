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
