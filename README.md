# GA4 Ecommerce Analytics

![BigQuery](https://img.shields.io/badge/BigQuery-SQL-blue)
![Power BI](https://img.shields.io/badge/Power%20BI-Dashboard-yellow)
![GA4](https://img.shields.io/badge/Google%20Analytics%204-Data-orange)

End-to-end ecommerce analytics project using Google Analytics 4 event data, BigQuery SQL and Power BI.

The project analyzes **4.3M+ GA4 events** to understand customer behavior, revenue drivers, product performance and acquisition channel effectiveness.

The goal of the project is to transform raw event-level data into analytical tables, business metrics and interactive dashboards that support ecommerce decision-making.

---

# Dashboard Preview

![Executive Overview](images/overview.png)

The Power BI dashboard contains four analytical pages:

- Executive Overview
- Customer & Funnel Analysis
- Product Performance
- Acquisition & Audience

---

# Business Questions

This project answers key ecommerce analytics questions:

- How does ecommerce performance change over time?
- Which products generate the most revenue?
- What is the difference between one-time and returning customers?
- Which marketing channels bring the most valuable customers?
- Which countries and audiences contribute the most revenue?
- How can ecommerce performance be improved based on customer and acquisition insights?

---

# Data Source

The project uses the public Google Analytics 4 ecommerce dataset:

`bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`

The dataset contains anonymized Google Merchandise Store events collected from:

**November 2020 — January 2021**

Dataset characteristics:

- **4.3M+ events analyzed**
- **~270K unique users**
- GA4 event-based data model
- Ecommerce purchase data
- Traffic acquisition information
- Product-level details
- Device and geographic information

---

# Tools & Technologies

- **BigQuery SQL** — data exploration, transformation, validation and analytical tables
- **Power BI** — dashboard development and visualization
- **GitHub** — documentation and version control

---

# SQL Analysis

The project includes SQL analysis covering:

- GA4 event structure exploration;
- nested field extraction;
- data quality validation;
- ecommerce KPI calculation;
- customer segmentation;
- product performance analysis;
- marketing channel analysis;
- analytical table creation for Power BI.

---

# Project Workflow

## 1. Data Discovery

The first stage focused on understanding the GA4 event structure.

Analyzed:

- available event types;
- date range;
- users and sessions;
- device categories;
- geographic distribution;
- traffic sources.

Key findings:

- Total events: ~4.3M
- Unique users: ~270K
- Most common events:
  - `page_view`
  - `user_engagement`

---

## 2. Data Quality Analysis

Before calculating business metrics, data quality checks were performed.

Validated:

- missing revenue values;
- missing product prices;
- transaction identifiers;
- purchase event consistency;
- availability of ecommerce attributes.

This step helped identify limitations of event-level GA4 data.

---

## 3. Ecommerce Metrics Analysis

Created core ecommerce metrics:

- total revenue;
- transactions;
- average order value;
- revenue trends;
- country performance;
- channel performance.

Key metrics:

| Metric | Value |
|---|---:|
| Total Revenue | ~$360.8K |
| Transactions | ~4.4K |
| Average Order Value | ~$81 |

---

## 4. Product Performance Analysis

Analyzed product-level performance:

- revenue contribution;
- purchased items;
- top-performing products.

Business questions:

- Which products generate the most revenue?
- Which items drive ecommerce performance?

---

## 5. Customer Analysis

Compared customer behavior between:

- one-time customers;
- returning customers.

Key insight:

Returning customers represent a smaller audience segment but generate significantly higher average order value.

| Customer Type | Customers | Revenue | AOV |
|---|---:|---:|---:|
| One-time | ~3.9K | ~$272K | ~$76 |
| Returning | ~500 | ~$88K | ~$189 |

---

# Key Insights

## Customer Value

Returning customers generate higher-value purchases compared to one-time customers, highlighting the importance of retention strategies.

## Marketing Channels

Organic search is one of the strongest revenue-driving channels, showing the importance of effective acquisition strategies.

## Audience Geography

Revenue distribution varies significantly across countries. Smaller audiences require careful interpretation because high revenue per user may be influenced by low sample sizes.

## Device Usage

Desktop users represent the largest audience segment, while mobile users remain an important audience for ecommerce optimization.

---

# Power BI Dashboard

The final dashboard contains four analytical pages.

## 1. Executive Overview

Includes:

- Total Revenue
- Transactions
- Average Order Value
- Revenue trend
- Top products

![Executive Overview](images/overview.png)

---

## 2. Customer & Funnel Analysis

Focuses on:

- customer segmentation;
- returning vs one-time customers;
- purchasing patterns.

![Customer Analysis](images/customer_and_funnel_analysis.png)

---

## 3. Product Performance

Analyzes:

- top products by revenue;
- product contribution to ecommerce results.

![Product Performance](images/product_performance.png)

---

## 4. Acquisition & Audience

Analyzes:

- audience geography;
- marketing channel efficiency;
- revenue contribution by channel.

![Acquisition & Audience](images/acquisition_and_audience.png)

---

# Project Structure

```
ga4-ecommerce-analytics
│
├── README.md
│
├── docs
│   ├── data_dictionary.md
│   └── data_source.md
│
├── images
│   ├── overview.png
│   ├── customer_and_funnel_analysis.png
│   ├── product_performance.png
│   └── acquisition_and_audience.png
│
├── power_bi
│   └── GA4_Ecommerce_Dashboard.pbix
│
└── sql
    ├── 01_data_discovery.sql
    ├── 02_data_quality.sql
    ├── 03_business_metrics.sql
    ├── 04_product_analysis.sql
    ├── 05_customer_analysis.sql
    └── 06_analytics_tables.sql
```

---

# How to Run

1. Open SQL scripts in BigQuery.
2. Run queries to reproduce analytical tables.
3. Export analytical tables for Power BI.
4. Open the Power BI dashboard file.

---

# Conclusion

This project demonstrates an end-to-end analytics workflow:

**Raw GA4 event data → SQL analysis → Analytical tables → Power BI dashboard → Business insights**

Skills demonstrated:

- SQL analytics;
- cloud data warehouse usage;
- ecommerce metrics;
- customer analytics;
- product analysis;
- dashboard development;
- translating data into business recommendations.

---

# Author

Anastasiia Petrova

Data Analyst Portfolio Project
