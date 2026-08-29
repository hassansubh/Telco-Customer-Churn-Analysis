# Customer Churn & Retention Analytics

An end-to-end data analytics project focused on understanding customer churn, identifying key churn drivers, and highlighting customer segments that may require targeted retention efforts.

The project follows a practical analytics workflow using **Python, SQL Server, and Power BI**, from data exploration and cleaning to business analysis and interactive dashboard development.

---

## 📌 Business Problem

Customer churn directly impacts recurring revenue and customer lifetime value. For a telecom business, understanding **who is leaving, which customer characteristics are associated with churn, and where churn is concentrated** can help the business design more targeted retention strategies.

This project aims to answer questions such as:

* What is the overall customer churn rate?
* Which contract types have the highest churn?
* How does churn vary across customer tenure?
* Which payment methods are associated with higher churn?
* How does churn differ by internet service?
* Are customers with certain support or security services less likely to churn?
* Which combinations of customer characteristics represent higher churn risk?
* What actionable insights can be derived for customer retention?

---

## 🎯 Project Objectives

1. Understand and validate the customer dataset.
2. Identify and address data quality issues.
3. Perform exploratory data analysis to understand customer behavior.
4. Use SQL to answer business-focused analytical questions.
5. Build analytical measures using DAX.
6. Develop an interactive Power BI dashboard.
7. Identify customer segments associated with elevated churn.
8. Translate analytical findings into practical retention recommendations.

---

## 🛠️ Tools & Technologies

| Tool           | Purpose                                      |
| -------------- | -------------------------------------------- |
| **Python**     | Data cleaning, exploration and analysis      |
| **Pandas**     | Data manipulation and transformation         |
| **NumPy**      | Numerical operations                         |
| **Matplotlib** | Data visualization                           |
| **Seaborn**    | Exploratory visualizations                   |
| **SQL Server** | Data validation and business analysis        |
| **Power BI**   | Data modeling, DAX and dashboard development |
| **DAX**        | Analytical measures and KPIs                 |

---

## 🔄 Project Workflow

```text
Raw Customer Data
        ↓
Data Understanding & Profiling
        ↓
Data Quality Investigation
        ↓
Data Cleaning & Transformation
        ↓
Exploratory Data Analysis
        ↓
SQL Business Analysis
        ↓
Power BI Data Modeling
        ↓
DAX Measures & KPIs
        ↓
Interactive Dashboard
        ↓
Business Insights & Recommendations
```

---

# 🐍 1. Python Analysis

Python was used during the initial analytical stage to understand the structure and quality of the dataset.

### Key activities

* Dataset shape and structure inspection
* Data type validation
* Missing-value investigation
* Duplicate checks
* Descriptive statistics
* Categorical variable analysis
* Numerical variable analysis
* Data cleaning and transformation
* Churn-focused exploratory data analysis
* Visualization of important customer patterns
* Correlation analysis where appropriate

### Libraries

```python
pandas
numpy
matplotlib
seaborn
```

The Python analysis helped establish an understanding of the dataset before moving into SQL and Power BI.

---

# 🗄️ 2. SQL Analysis

SQL Server was used to perform structured business analysis and answer specific analytical questions.

### Analysis included

* Customer count and duplicate validation
* Churn analysis
* Customer segmentation
* Contract analysis
* Service-level analysis
* Payment method analysis
* Tenure analysis
* Aggregations and grouping
* CTEs
* Window functions
* Date-based analysis
* Business-oriented customer metrics

SQL was used not only for querying data, but also to demonstrate the ability to translate business questions into analytical queries.

---

# 📊 3. Power BI Dashboard

The final analysis was transformed into an interactive Power BI dashboard consisting of three analytical pages.

## Page 1: Executive Overview

Provides a high-level view of customer churn performance.

### Key components

* Total Customers
* Churned Customers
* Churn Rate
* Average Monthly Charges
* Overall Churn / Retention
* Churn Rate by Contract
* Churn Rate by Tenure
* Key Business Insights

The page is designed for management-level consumption, allowing users to understand the overall churn situation quickly.

---

## Page 2: Churn Drivers

Focuses on factors associated with customer churn.

### Key analysis areas

* Churn by Payment Method
* Churn by Internet Service
* Churn by Tech Support
* Churn by Online Security
* Additional categorical churn comparisons

Interactive slicers allow users to explore the results across different customer groups.

---

## Page 3: Customer Risk & Segmentation

Focuses on identifying customer profiles and combinations of characteristics associated with higher churn.

### Key components

* Tenure vs Monthly Charges analysis
* Churn risk matrix
* Customer-level detail table
* Contract and service segmentation
* Customer churn status

This page moves from aggregated analysis toward customer-level investigation.

---

# 📐 DAX & Data Modeling

Power BI was used to create analytical measures for dynamic reporting.

Examples of metrics include:

* Total Customers
* Churned Customers
* Churn Rate
* Average Monthly Charges

The dashboard uses these measures to ensure that KPIs and visualizations respond dynamically to slicer selections.

---

# 🔎 Key Business Insights

The analysis highlights several important churn patterns.

### 1. Contract Type

Month-to-month customers demonstrate substantially higher churn than customers on longer-term contracts.

This suggests that customers without long-term commitments may represent an important retention opportunity.

### 2. Customer Tenure

Churn is concentrated more heavily among newer customers compared with customers who have remained with the company for longer periods.

This indicates that the early customer lifecycle may require stronger onboarding and engagement strategies.

### 3. Service & Support

Customer churn varies across service and support categories, suggesting that the availability and adoption of additional services may be associated with customer retention.

### 4. Payment Method

Churn rates differ across payment methods, making payment behavior another useful dimension for customer segmentation and retention analysis.

> Exact values and patterns are presented in the Power BI dashboard and analysis notebooks.

---

# 💡 Business Recommendations

Based on the observed churn patterns, the business could consider:

### 1. Strengthen Early-Customer Retention

Develop targeted onboarding and engagement programs for customers during their early tenure.

### 2. Target Month-to-Month Customers

Identify high-risk month-to-month customers and offer appropriate incentives to encourage longer-term commitments.

### 3. Investigate High-Risk Service Segments

Analyze customers combining multiple high-risk characteristics and prioritize them for retention campaigns.

### 4. Improve Customer Support Engagement

Investigate whether customers without support-related services experience higher churn and evaluate whether targeted support offerings could improve retention.

### 5. Use Customer Segmentation for Retention

Instead of applying the same retention strategy to every customer, use customer characteristics such as tenure, contract, service usage and charges to prioritize interventions.

---

# 📁 Project Structure

```text
Customer-Churn-Analysis/
│
├── data/
│   └── telco_customer_churn.csv
│
├── python/
│   └── churn_analysis.ipynb
│
├── sql/
│   └── churn_analysis.sql
│
├── powerbi/
│   └── Customer_Churn.pbix
│
├── screenshots/
│   ├── overview.png
│   ├── churn-drivers.png
│   └── customer-risk.png
│
└── README.md
```

---

# 📷 Dashboard Preview

## Executive Overview

*Add Page 1 dashboard screenshot here.*

## Churn Drivers

*Add Page 2 dashboard screenshot here.*

## Customer Risk & Segmentation

*Add Page 3 dashboard screenshot here.*

---

# 📌 Dataset

The project uses the **Telco Customer Churn** dataset containing customer demographic, account, service and churn information.

The dataset includes variables related to:

* Customer demographics
* Account information
* Contract type
* Tenure
* Internet services
* Support and security services
* Payment methods
* Monthly charges
* Total charges
* Churn status

---

# 🚀 Key Skills Demonstrated

This project demonstrates practical experience in:

* Data Cleaning
* Exploratory Data Analysis
* Data Quality Validation
* Business Problem Solving
* Python / Pandas
* SQL Server
* CTEs
* Window Functions
* Aggregations
* Data Modeling
* DAX
* Power BI
* Interactive Dashboard Design
* Customer Segmentation
* Churn Analysis
* Business Insights
* Data-Driven Recommendations

---

# 👤 Author

**Hassan Subhan**

Aspiring Data Analyst focused on transforming raw data into actionable business insights using **Python, SQL and Power BI**.
