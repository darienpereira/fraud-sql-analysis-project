# Fraud Transaction Analysis & Risk Scoring Project

![Fraud Analysis](screenshots/fraud_risk_scores.png)

## Project Overview

This project simulates a banking fraud monitoring and transaction risk assessment system using PostgreSQL and SQL.

The objective of this project is to analyse customer transactions, identify suspicious activity patterns, and create a fraud risk classification model.

The analysis focuses on detecting potential fraud indicators including:

- High-value transactions
- Suspicious merchants
- Foreign transactions
- Unusual transaction times
- Customer spending behaviour

---

# Business Problem

Banks process millions of transactions daily and require effective monitoring systems to identify suspicious activity.

The aim of this project was to answer key fraud analysis questions:

- Which transactions are potentially fraudulent?
- How many fraud cases have occurred?
- Which countries have higher fraud activity?
- Which transactions require further investigation?
- Which customers show unusual spending behaviour?
- Can transactions be classified into different risk levels?

---

# Tools Used

- PostgreSQL
- pgAdmin 4
- SQL
- VS Code
- GitHub

---

# Dataset

The project uses a sample banking transaction dataset stored in a PostgreSQL database.

The reporting workflow is:

```
transactions table
        ↓
SQL fraud analysis
        ↓
Fraud risk scoring model
        ↓
fraud_dashboard view
        ↓
fraud_dashboard.csv
        ↓
Power BI Dashboard
```

The exported dataset (`fraud_dashboard.csv`) contains the following fields:

| Column | Description |
|---|---|
| transaction_id | Unique transaction identifier |
| customer_name | Customer name |
| transaction_time | Date and time of transaction |
| merchant | Merchant/business |
| country | Transaction location |
| amount | Transaction amount |
| payment_method | Payment method used |
| is_fraud | Fraud flag |
| risk_level | SQL-generated risk classification |

---

# Database Structure

The project uses a PostgreSQL database:

```
fraud_project
```

The main table used for analysis:

```
transactions
```

## Transactions Table

| Column | Description |
|---|---|
| transaction_id | Unique transaction identifier |
| customer_name | Customer making the transaction |
| transaction_time | Date and time of transaction |
| merchant | Merchant/business involved |
| country | Transaction location |
| amount | Transaction value |
| payment_method | Payment method used |
| is_fraud | Fraud classification indicator |

---

# SQL Analysis Performed

## 1. Identify Fraudulent Transactions

Transactions flagged as fraudulent were identified using SQL filtering.

```sql
SELECT *
FROM transactions
WHERE is_fraud = TRUE;
```

Result:

## Fraudulent Transactions

Filtered transactions flagged as fraudulent.

### Screenshot 1: Fraud Transactions

![Fraud Transactions](screenshots/fraud_transactions.png)

### Screenshot 2: Detailed Fraud Transactions Results

![Fraud Transactions Detail](screenshots/fraud_transactions_2.png)

---

## 2. Fraud Case Count

Calculated the total number of fraud cases.

```sql
SELECT COUNT(*) AS fraud_cases
FROM transactions
WHERE is_fraud = TRUE;
```

Result:

![Fraud Case Count](screenshots/fraud_cases_count.png)

---

## 3. Highest Value Transactions

Identified large transactions requiring additional investigation.

```sql
SELECT
    customer_name,
    merchant,
    amount
FROM transactions
ORDER BY amount DESC;
```

Result:

![Largest Transactions](screenshots/largest_transactions.png)

---

## 4. Fraud Analysis by Country

Analysed geographical fraud patterns.

```sql
SELECT
    country,
    COUNT(*) AS fraud_cases
FROM transactions
WHERE is_fraud = TRUE
GROUP BY country
ORDER BY fraud_cases DESC;
```

Result:

![Fraud By Country](screenshots/fraud_by_country.png)

---

## 5. Customer Spending Analysis

Reviewed customer transaction behaviour.

```sql
SELECT
    customer_name,
    SUM(amount) AS total_spent
FROM transactions
GROUP BY customer_name
ORDER BY total_spent DESC;
```

Result:

![Customer Spending](screenshots/customer_spending.png)

---

## 6. High-Value Transaction Monitoring

Flagged transactions above £1000 for additional review.

```sql
SELECT *
FROM transactions
WHERE amount > 1000
ORDER BY amount DESC;
```

Result:

### Screenshot 1: High Value Transactions

![High Value Transactions](screenshots/high_value_transactions.png)

### Screenshot 2: Detailed High Value Transactions Results

![High Value Transactions Detail](screenshots/high_value_transactions_2.png)

---

## 7. Unusual Transaction Time Analysis

Identified transactions occurring during unusual hours.

```sql
SELECT
    customer_name,
    merchant,
    transaction_time,
    amount
FROM transactions
WHERE EXTRACT(HOUR FROM transaction_time) >= 22
OR EXTRACT(HOUR FROM transaction_time) <= 5;
```

Result:

![Late Night Transactions](screenshots/late_night_transactions.png)

---

## 8. Fraud Summary Reporting

Compared fraudulent and legitimate transactions.

```sql
SELECT
    is_fraud,
    COUNT(*) AS total_transactions
FROM transactions
GROUP BY is_fraud;
```

Result:

![Fraud Summary](screenshots/fraud_summary.png)

---

# Fraud Risk Scoring Model

A SQL-based risk scoring model was created to classify transactions into:

- Low Risk
- Medium Risk
- High Risk

The model uses transaction behaviour indicators to identify suspicious activity.

## Risk Rules

| Indicator | Risk Level |
|---|---|
| Transaction amount above £5000 | High Risk |
| Crypto, gambling, or gaming merchants | High Risk |
| Foreign transactions above £1000 | Medium Risk |
| Transactions between 22:00 and 05:00 | Medium Risk |
| Normal transaction behaviour | Low Risk |

---

## Risk Scoring SQL Logic

Example:

```sql
CASE

WHEN amount >= 5000
THEN 'High Risk'

WHEN merchant IN ('Crypto Exchange',
                  'Online Casino',
                  'Gaming Website')
THEN 'High Risk'

WHEN country <> 'UK'
AND amount >= 1000
THEN 'Medium Risk'

WHEN EXTRACT(HOUR FROM transaction_time) >= 22
OR EXTRACT(HOUR FROM transaction_time) <= 5
THEN 'Medium Risk'

ELSE 'Low Risk'

END AS risk_level
```

---

## Risk Score Results

![Fraud Risk Scores](screenshots/fraud_risk_scores.png)

---

# How to Run

1. Create PostgreSQL database:

CREATE DATABASE fraud_project;

2. Run:

create_table.sql

3. Load sample data:

insert_data.sql

4. Run analysis queries:

fraud_queries.sql

5. Create fraud risk scoring view:

fraud_risk_scoring.sql

---

# Key Findings

The analysis identified several fraud indicators:

- High-value transactions require additional monitoring.
- Certain merchant categories may present higher fraud risk.
- Foreign transactions combined with large amounts require investigation.
- Late-night transactions can indicate unusual behaviour.
- SQL-based risk classification can help prioritise fraud investigations.

---

# Future Improvements

Future development of this project could include:

- Expanding the dataset with thousands of transactions.
- Adding automated fraud alerts.
- Creating customer risk profiles.
- Connecting PostgreSQL data to a Power BI dashboard.
- Creating real-time fraud monitoring using streaming technologies.

---

# Skills Demonstrated

- PostgreSQL database management
- SQL querying
- Fraud investigation analysis
- Risk scoring using SQL CASE statements
- Data aggregation and reporting
- Business intelligence preparation
- Data visualisation preparation
- VS Code project organisation
- GitHub portfolio development
