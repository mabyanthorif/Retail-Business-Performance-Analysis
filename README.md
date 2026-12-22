# Retail Business Performance Analysis (SQL Server & Power BI)

An end-to-end retail analytics project simulating real-world business reporting—from relational data extraction and validation in SQL Server (T-SQL) to Star Schema modeling, custom DAX calculations, and interactive dashboarding in Power BI.

## Executive Summary
- **Total Revenue:** $1.64M
- **Total Orders:** 4,000
- **Unique Customers:** 1,200
- **Top Categories:** Home ($473,002.14) and Sports ($403,963.89)
- **Cities with the Most Orders:** Sheffield (555) and Birmingham (554)

## Business Objectives
1. Analyze sales performance across product categories and cities.
2. Identify high-spending customers for potential retention programs.
3. Understand customer preferences across payment methods.
4. Build an interactive dashboard to monitor business performance and view transaction details.

## Tools & Data Source
- **Database:** Microsoft SQL Server (T-SQL) for data exploration, validation, aggregation, and JOIN operations.
- **Visualization:** Microsoft Power BI for data modeling, DAX calculations, and dashboard development.
- **Dataset:** [Kaggle – Public Retail SQL Dataset](https://www.kaggle.com/datasets/nudratabbas/sql-practice-dataset-1-easy-queries). A public dataset used for this analysis project.

## Repository Structure

    ├── query_retail_sales.sql
    ├── Dashboard_Performa_Bisnis_Retail.pbix
    ├── Overview Page.jpeg
    ├── Details Page.jpeg
    └── README.md

## Project Workflow

### 1. Data Exploration and SQL Analysis
- **Data Inspection:** Reviewed the `customers`, `orders`, and `products` tables using `SELECT TOP 10`. Checked for missing values and duplicate records.
- **Data Aggregation:** Used `GROUP BY` and `COUNT` to analyze orders by city, payment method, and customer age group.
- **Customer Analysis:** Joined transaction and master tables to calculate customer spending and identify the Top 5 highest-spending customers.

### 2. Data Modeling and DAX
- **Data Modeling:** Connected the `orders` table with `customers` and `products` using One-to-Many relationships.
- **DAX Measures:** Created measures for key metrics, including Total Revenue, Total Orders, Total Customers, and Total Quantity.

### 3. Power BI Dashboard
The dashboard uses a dark theme and consists of two pages:

#### Overview Page
Displays the main business metrics, revenue by product category, order volume by city, and slicers for interactive filtering.

![Overview Page](./Overview%20Page.jpeg)

#### Details Page
Provides a transaction-level table where users can view and filter individual order records.

![Details Page](./Details%20Page.jpeg)

## Key Insights & Recommendations

1. **Revenue by Product Category**
   - **Finding:** Home generates the highest revenue at $473,002.14, followed by Sports at $403,963.89. Electronics records the lowest revenue among the three, at $208,470.02.
   - **Recommendation:** Review the Electronics product range, pricing, and stock availability. Cross-selling promotions could also be tested with customers purchasing Home and Sports products.

2. **Orders by City**
   - **Finding:** Sheffield and Birmingham have the highest order volumes, with 555 and 554 orders respectively.
   - **Recommendation:** Consider these cities when planning inventory and local promotions. Revenue and Average Order Value (AOV) should also be reviewed to get a better picture of each city's sales performance.

3. **Payment Method Distribution**
   - **Finding:** Order distribution across payment methods is relatively balanced:
     - Cash: 1,362 orders (34.1%)
     - Card: 1,345 orders (33.6%)
     - Online: 1,293 orders (32.3%)
   - **Recommendation:** Continue supporting all three payment methods. Digital payment promotions can also be tested to see whether customers are willing to use Card or Online payments more often.

4. **High-Spending Customers**
   - **Finding:** Customer C0299 from Birmingham has the highest cumulative spending, totaling $5,124.21.
   - **Recommendation:** Consider loyalty benefits or personalized offers for the highest-spending customers. Further analysis using RFM segmentation could help identify other valuable customers.

## Contact
Open to opportunities in Data Analyst and Reporting & Operations Analyst roles.
- **LinkedIn:** [linkedin.com/in/mabyanthorif](https://www.linkedin.com/in/mabyanthorif/)
