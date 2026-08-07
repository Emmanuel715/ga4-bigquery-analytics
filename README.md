# GA4 Ecommerce Analytics

![BigQuery](https://img.shields.io/badge/BigQuery-SQL-blue)
![Power BI](https://img.shields.io/badge/Power%20BI-Dashboard-yellow)
![GA4](https://img.shields.io/badge/Google%20Analytics%204-Data-orange)

## Project Overview

This project analyzes Google Analytics 4 ecommerce data to understand user behavior, purchasing patterns, product performance, and marketing channel effectiveness.

The goal of the project is to transform raw GA4 event data into actionable business insights using SQL in BigQuery and interactive dashboards in Power BI.

The analysis focuses on answering key business questions:

* How does ecommerce performance change over time?
* Which products generate the most revenue?
* What is the difference between one-time and returning customers?
* Which marketing channels bring the most valuable customers?
* Which countries and audiences contribute the most revenue?

![Executive Overview](images/overview.png)

---

## Data Source

The project uses the public Google Analytics 4 ecommerce dataset:

`bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`

The dataset contains anonymized Google Merchandise Store events collected from November 2020 to January 2021.

The data follows the GA4 event-based model and includes:

* user activity events;
* traffic acquisition information;
* ecommerce purchase data;
* product-level details;
* device and geographic information.

---

## Tools & Technologies

* **BigQuery SQL** — data exploration, cleaning, transformation, and analytical tables
* **Power BI** — dashboard development and visualization
* **GitHub** — project documentation and version control

---

# Project Workflow

## 1. Data Discovery

The first stage focused on understanding the GA4 event structure.

Performed analysis of:

* available event types;
* date range;
* users and sessions;
* device categories;
* geographic distribution;
* traffic sources.

Key findings:

* Total events: ~4.3M
* Unique users: ~270K
* Analysis period: November 2020 — January 2021
* Most common events:

  * `page_view`
  * `user_engagement`

---

## 2. Data Quality Analysis

Before building business metrics, data quality checks were performed.

Validated:

* missing revenue values;
* missing product prices;
* transaction identifiers;
* purchase event consistency;
* availability of ecommerce attributes.

This step helped identify potential limitations of GA4 event-level data.

---

## 3. Business Metrics Analysis

Created core ecommerce metrics:

* total revenue;
* transactions;
* average order value;
* revenue by month;
* revenue by country;
* channel performance.

Key metrics:

| Metric              |    Value |
| ------------------- | -------: |
| Total Revenue       | ~$360.8K |
| Transactions        |    ~4.4K |
| Average Order Value |     ~$81 |

---

## 4. Product Performance Analysis

Analyzed product-level performance:

* revenue contribution;
* purchased items;
* top-performing products.

Questions answered:

* Which products generate the most revenue?
* Which items drive ecommerce performance?

---

## 5. Customer Analysis

Analyzed customer behavior and customer value.

Compared:

* one-time customers;
* returning customers.

Key insight:

Returning customers generated significantly higher average order value.

| Customer Type | Customers | Revenue |   AOV |
| ------------- | --------: | ------: | ----: |
| One-time      |     ~3.9K |  ~$272K |  ~$76 |
| Returning     |      ~500 |   ~$88K | ~$189 |

---

# Power BI Dashboard

The final dashboard contains four analytical pages.

[Download Power BI Dashboard](power_bi/GA4_Ecommerce_Dashboard.pbix)

## 1. Executive Overview

Provides a high-level business summary:

* Total Revenue
* Transactions
* Average Order Value
* Revenue trend
* Top products

![Executive Overview](images/overview.png)

---

## 2. Customer & Funnel Analysis

Focuses on customer behavior:

* customer segmentation;
* returning vs one-time customers;
* purchasing patterns.

![Customer Analysis](images/customer_and_funnel_analysis.png)

---

## 3. Product Performance

Analyzes product contribution to ecommerce results:

* top products by revenue;
* product performance metrics.

![Product Performance](images/product_performance.png)

---

## 4. Acquisition & Audience

Analyzes:

* audience geography;
* marketing channel efficiency;
* revenue contribution by channel.

![Acquisition & Audience](images/acquisition_and_audience.png)

---

# Key Insights

### Customer Value

Returning customers represent a smaller audience segment but generate higher-value purchases compared to one-time customers.

### Marketing Channels

Organic search is one of the strongest revenue-driving channels, showing the importance of efficient acquisition sources.

### Audience Geography

Revenue distribution varies significantly across countries. Small audiences should be interpreted carefully because high revenue per user may be influenced by low sample sizes.

### Device Usage

Desktop users represent the largest audience segment, while mobile users remain an important audience for ecommerce optimization.

---

# Project Structure

```
GA4-Ecommerce-Analytics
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

# Conclusion

This project demonstrates an end-to-end analytics workflow:

**Raw GA4 event data → SQL analysis → Analytical tables → Power BI dashboard → Business insights**

The project highlights skills in:

* SQL data analysis;
* working with cloud data warehouses;
* ecommerce metrics;
* customer analytics;
* dashboard development;
* translating data into business recommendations.

---

# Author

Anastasiia Petrova

Data Analyst Portfolio Project
