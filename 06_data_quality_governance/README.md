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
