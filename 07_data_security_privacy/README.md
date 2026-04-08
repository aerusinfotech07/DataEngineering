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
