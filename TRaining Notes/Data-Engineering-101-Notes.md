# Data Engineering 101 - Notes

**Overview**
Data engineering is the discipline of designing, building, and operating systems that collect, process, store, and serve data at scale. The goal is to turn raw data into reliable, well-structured, and accessible information that supports analytics, reporting, and machine learning.

Key outcomes:
- Reliable data pipelines
- High-quality, governed data
- Scalable storage and compute
- Fast and trustworthy analytics

**Role Of A Data Engineer**
- Build and maintain data pipelines and platforms.
- Ensure data quality, lineage, and governance.
- Optimize storage and query performance.
- Enable data scientists and analysts with clean, timely data.

---

**Data Pipeline Fundamentals**
A data pipeline is an automated workflow that moves data from sources to destinations for analysis.

Typical stages:
- Ingestion: Collect data from databases, APIs, files, streams.
- Processing: Clean, validate, enrich, and aggregate.
- Storage: Persist in warehouse, lake, or lakehouse.
- Consumption: BI dashboards, analytics, ML models.

Diagram: End-to-end pipeline
```
[Sources] --> [Ingestion] --> [Processing] --> [Storage] --> [Consumers]
   DBs          Batch/Stream      ETL/ELT        DWH/Lake      BI/ML/Apps
```

Example: Simple pipeline
- Extract daily sales from MySQL.
- Clean invalid rows and compute revenue.
- Load into a warehouse table for dashboards.

---

**ETL Explained (Extract, Transform, Load)**
ETL is a core process for preparing data.

Steps:
- Extract: Pull data from sources.
- Transform: Clean, normalize, deduplicate, enrich.
- Load: Write to target system for analysis.

Diagram: ETL flow
```
[Source Systems] -> (Extract) -> (Transform) -> (Load) -> [Warehouse]
```

Example: ETL logic (pseudo)
```python
# Extract
rows = read_mysql("sales")
# Transform
rows = [r for r in rows if r.amount > 0]
rows = add_column(rows, "revenue", r.amount * r.price)
# Load
write_warehouse("fact_sales", rows)
```

Note: ELT is a variant where raw data is loaded first, then transformed in the warehouse.

---

**Core Concepts**

**Data Warehousing**
A data warehouse stores structured, analytics-ready data optimized for queries and reporting.

Characteristics:
- Structured schemas
- High-performance analytical queries
- Historical data retention

Diagram: Warehouse as central hub
```
[Operational DBs] --> [ETL] --> [Data Warehouse] --> [BI/Analytics]
```

**Data Lakes**
A data lake stores raw data in its native format, including structured, semi-structured, and unstructured data.

Use cases:
- Store everything at low cost
- Power ML and exploratory analytics

**Lakehouse (hybrid)**
Combines data lake flexibility with warehouse performance.

Diagram: Lake vs Warehouse vs Lakehouse
```
Data Lake:    [Raw Files + Logs + Images + JSON]
Warehouse:    [Curated Tables + Schemas + BI]
Lakehouse:    [Raw + Curated + ACID + BI/ML]
```

**Data Modeling**
Data modeling defines how data is organized and related.

Types:
- Conceptual: High-level business view
- Logical: Entities and relationships
- Physical: Tables, indexes, partitions

Common warehouse model: Star Schema
```
            [Dim_Date]
                |
[Dim_Customer]--|--[Fact_Sales]--[Dim_Product]
                |
            [Dim_Store]
```

**Data Pipelines**
Pipelines automate data movement and transformations with orchestration and monitoring.

Common orchestration tools:
- Apache Airflow
- Luigi

Diagram: DAG orchestration
```
         [Extract]
             |
      [Validate]
       /      \
 [Transform]  [Audit]
       \      /
        [Load]
```

---

**Databases: SQL vs NoSQL**

SQL (Relational):
- Structured tables and schemas
- Strong consistency and joins
- Best for OLTP and reporting

Examples: MySQL, PostgreSQL

NoSQL (Non-relational):
- Flexible schema for semi-structured data
- Horizontal scalability
- Best for high-velocity or unstructured data

Examples: MongoDB, Cassandra

---

**Processing Frameworks**

Apache Hadoop:
- Distributed storage and batch processing
- Good for large-scale, cost-efficient workloads

Apache Spark:
- In-memory processing
- Supports batch, streaming, SQL, and ML workloads

---

**Data Warehousing Solutions**
- Amazon Redshift: Managed, columnar warehouse
- Google BigQuery: Serverless, highly scalable
- Snowflake: Cloud-native, elastic compute and storage

---

**Data Quality And Governance**

Data Quality Dimensions:
- Accuracy
- Completeness
- Consistency
- Timeliness
- Uniqueness

Quality controls:
- Validation rules
- Schema checks
- Deduplication
- Outlier detection

Diagram: Quality gates
```
[Raw Data] -> [Validation] -> [Quarantine/Reject]
                      \
                       -> [Clean Data] -> [Warehouse]
```

Governance:
- Data ownership and stewardship
- Policies for access and retention
- Compliance with GDPR, CCPA

Security practices:
- Encryption at rest and in transit
- Role-based access control
- Audit logs

---

**Performance Optimization**

Query Optimization:
- Use indexes for frequently filtered columns
- Rewrite queries to reduce scans
- Review query execution plans

Indexing Strategies:
- Single-column index
- Composite index
- Bitmap index (low-cardinality columns)

Partitioning And Sharding:
- Partitioning splits data by time or key within a system
- Sharding distributes data across systems

Diagram: Partitioning and sharding
```
Partitioning (single system):
Table_2024 | Table_2025 | Table_2026

Sharding (multiple systems):
Shard A | Shard B | Shard C
```

---

**Scalability And Reliability**

Designing for Scalability:
- Horizontal scaling
- Load balancing
- Distributed architecture

Fault Tolerance:
- Replication
- Backups
- Failover systems

Monitoring And Maintenance:
- Pipeline health metrics
- Job latency and throughput
- Data freshness SLAs

---

**Hands-On Example Project**
Project: Daily sales analytics pipeline

Steps:
1. Extract sales data from MySQL.
2. Validate schema and remove invalid rows.
3. Transform to daily aggregates by store and product.
4. Load into a warehouse table.
5. Build a dashboard for revenue trends.

Example SQL aggregation:
```sql
INSERT INTO fact_sales_daily (sale_date, store_id, product_id, revenue)
SELECT sale_date, store_id, product_id, SUM(price * quantity) AS revenue
FROM staging_sales
GROUP BY sale_date, store_id, product_id;
```

---

**Career Paths**
- Data Engineer: Build pipelines, storage, and processing.
- Data Architect: Design enterprise data architecture.
- ETL Developer: Specialize in ETL pipelines and data integration.
- DataOps Engineer: Operate and monitor data pipelines with DevOps principles.
- Machine Learning Engineer: Build ML pipelines and productionize models.
- Big Data Engineer: Focus on large-scale distributed systems.

---

**Future Trends**
- Real-time processing and streaming analytics
- AI-assisted data quality and anomaly detection
- DataOps for automation and reliability
- Cloud-native lakehouse architectures
- Privacy-preserving analytics and compliance-first design

---

**Detailed Summary**
Data engineering builds the foundation for analytics and machine learning by moving data from raw sources to clean, reliable storage. The core workflow is the pipeline, typically implemented as ETL or ELT, where data is extracted, transformed, and loaded into a warehouse or lake. Data engineers design scalable architectures, model data for fast queries, and ensure quality through validation and governance. Performance is improved using indexing, partitioning, and query tuning, while reliability is achieved with replication, monitoring, and fault-tolerant design. Modern data engineering spans batch and streaming processing using tools like Spark, Hadoop, Airflow, and cloud warehouses such as Redshift, BigQuery, and Snowflake. Career paths include data engineering, architecture, DataOps, and ML engineering. The field continues to evolve with real-time analytics, cloud-native systems, and stronger governance requirements.
