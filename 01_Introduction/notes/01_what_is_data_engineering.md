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

![Data sources, Data Engineering, and consumers](../images/de_roles_flow.svg)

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

![Ingestion layers through bronze, silver, gold to BI, DS, ML, and apps](../images/de_medallion_architecture.svg)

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
