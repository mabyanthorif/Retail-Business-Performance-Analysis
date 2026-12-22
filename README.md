# Retail Business Performance Analysis (SQL Server & Power BI)

An end-to-end retail analytics project simulating real-world business reporting—from relational data extraction and validation in SQL Server (T-SQL) to Star Schema modeling, custom DAX calculations, and interactive dashboarding in Power BI.

## Executive Summary
* **Total Revenue:** `$1.64M` *(verify exact value from `.pbix`)*
* **Total Orders:** `4,000`
* **Unique Customers:** `1,200` *(verify exact value from `.pbix`)*
* **Top Categories:** Home (`$473,002.14`) & Sports (`$403,963.89`)
* **Top Markets by Volume:** Sheffield (`555` orders) & Birmingham (`554` orders)

## Business Objectives
1. Track overall sales performance and revenue contribution across product categories and cities.
2. Identify high-value (VIP) customers to support targeted retention initiatives.
3. Evaluate customer payment channel distribution to ensure frictionless checkout operations.
4. Provide management with an interactive executive overview alongside a granular transaction lookup view.

## Tools & Data Source
* **Database:** Microsoft SQL Server (T-SQL) — data exploration, validation, aggregation, and multi-table JOINs.
* **BI & Visualization:** Microsoft Power BI — relational data modeling, DAX measures, and interactive reporting.
* **Dataset:** [Kaggle — Public Retail SQL Dataset](https://www.kaggle.com/datasets/nudratabbas/sql-practice-dataset-1-easy-queries) *(simulated public dataset used for proof-of-concept analysis).*

## Repository Structure
```text
├── query_retail_sales.sql           # T-SQL scripts for EDA, validation & aggregations
├── [your-file-name].pbix            # Interactive Power BI report
├── assets/
│   ├── data-model-erd.png           # Power BI Model View (One-to-Many schema)
│   ├── dashboard-overview.png       # Overview Page screenshot
│   └── dashboard-details.png        # Details Page screenshot
└── README.md
