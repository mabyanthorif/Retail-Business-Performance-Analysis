# Retail Business Performance Analysis (SQL Server & Power BI)

An end-to-end retail analytics project simulating real-world business reporting—from relational data extraction and validation in SQL Server (T-SQL) to Star Schema modeling, custom DAX calculations, and interactive dashboarding in Power BI.

## Executive Summary
- **Total Revenue:** `$1.64M`
- **Total Orders:** `4,000`
- **Unique Customers:** `1,200`
- **Top Categories:** Home (`$473,002.14`) & Sports (`$403,963.89`)
- **Top Markets by Volume:** Sheffield (`555` orders) & Birmingham (`554` orders)

## Business Objectives
1. Track overall sales performance and revenue contribution across product categories and cities.
2. Identify high-value (VIP) customers to support targeted retention initiatives.
3. Evaluate customer payment channel distribution to ensure frictionless checkout operations.
4. Provide management with an interactive executive overview alongside a granular transaction lookup view.

## Tools & Data Source
- **Database:** Microsoft SQL Server (T-SQL) — data exploration, validation, aggregation, and multi-table JOINs.
- **BI & Visualization:** Microsoft Power BI — relational data modeling, DAX measures, and interactive reporting.
- **Dataset:** [Kaggle — Public Retail SQL Dataset](https://www.kaggle.com/datasets/nudratabbas/sql-practice-dataset-1-easy-queries) *(simulated public dataset used for proof-of-concept analysis).*

## Repository Structure

    ├── query_retail_sales.sql    # T-SQL scripts for EDA, validation & aggregations
    ├── Dashboard_Performa_Bisnis_Retail.pbix                    # Interactive Power BI report
    ├── Overview Page.jpeg        # Overview Page screenshot
    ├── Details Page.jpeg         # Details Page screenshot
    └── README.md

## Technical Workflow

### 1. Data Exploration, Validation & SQL Extraction
- **Schema & Quality Checks:** Inspected `customers`, `orders`, and `products` tables using `SELECT TOP 10` and verified that the dataset contains no missing values or duplicate records.
- **Descriptive Aggregations:** Used `GROUP BY` and `COUNT` queries to summarize order volume across cities, payment methods, and customer age groups.
- **Multi-Table Analysis:** Combined transaction and master tables using **Multiple JOINs** to calculate customer-level spending and isolate the Top 5 VIP customers.

### 2. Data Modeling & DAX (Power BI)
- **Relational Modeling:** Connected the fact table (`orders`) with dimension tables (`customers` and `products`) using **One-to-Many** relationships to enable clean cross-filtering.
- **Custom DAX Measures:** Authored explicit DAX measures for core KPIs including *Total Revenue*, *Total Orders*, *Total Customers*, and *Total Quantity*.

### 3. Interactive Dashboard Design
Designed with a **Dark Mode** executive theme across two pages:
- **Overview Page:** High-level KPI cards, category revenue breakdown, city-level volume, and dynamic slicers for rapid filtering.

  ![Dashboard Overview](./Overview%20Page.jpeg)

- **Details Page:** Granular tabular grid enabling stakeholders to inspect and filter individual transaction records.

  ![Dashboard Details](./Details%20Page.jpeg)

## Key Insights & Business Recommendations

1. **Category Revenue Concentration (2.27x Gap)**
   - **Finding:** **Home** (`$473,002.14`) and **Sports** (`$403,963.89`) drive the highest revenue, while **Electronics** trails at `$208,470.02` (a `$264,532.12` gap behind Home).
   - **Recommendation:** Audit the Electronics assortment (pricing, SKU availability, and margin structure) and test targeted cross-selling promotions aimed at existing Home and Sports shoppers to lift category share.

2. **Regional Demand Hubs**
   - **Finding:** **Sheffield** (`555` orders) and **Birmingham** (`554` orders) record the highest transaction volumes.
   - **Recommendation:** Prioritize inventory allocation and localized marketing in Sheffield and Birmingham. In future iterations, pair order volume with regional revenue and *Average Order Value (AOV)* to distinguish high-volume markets from high-value markets.

3. **Balanced Omnichannel Payment Preferences**
   - **Finding:** Order share is nearly equal across **Cash** (`1,362` orders | `34.1%`), **Card** (`1,345` orders | `33.6%`), and **Online** (`1,293` orders | `32.3%`).
   - **Recommendation:** Maintain full omnichannel checkout support since no single channel dominates. If cash handling creates higher reconciliation overhead, run low-friction digital payment incentives to shift volume gradually toward Card/Online.

4. **High-Value Customer Retention**
   - **Finding:** Customer `C0299` (Birmingham) is the top spender with `$5,124.21` in cumulative checkout value.
   - **Recommendation:** Introduce a VIP loyalty tier (early access, free shipping, or personalized bundles) targeting the Top 5 spenders, and expand to **RFM segmentation** to prevent silent churn among high-value accounts.

## Next Steps (Planned Enhancements)
- Add a Power BI **Model View (ERD)** screenshot and separate DAX documentation file (`dax_measures.md`).
- Add a dedicated `Date` dimension table for Month-over-Month (MoM) / Year-over-Year (YoY) growth comparisons and time-series forecasting.
- Expand customer analytics into RFM segmentation and cohort retention analysis.

## Contact
Open to **Data Analyst** / **Reporting & Operations Analyst** opportunities and technical feedback.
- **LinkedIn:** [linkedin.com/in/mabyanthorif](https://www.linkedin.com/in/mabyanthorif/)
