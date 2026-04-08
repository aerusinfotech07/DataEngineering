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
