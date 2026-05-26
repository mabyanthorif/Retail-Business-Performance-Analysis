# Portfolio Project: Retail Sales Data Analysis

> **Note:** This is a personal practice/portfolio project created to demonstrate basic data analytics skills, from SQL data extraction to visualization in Power BI. The dataset used is a public dummy dataset for practice purposes.

## Project Overview
This project simulates the tasks of a beginner Data Analyst in processing retail sales transaction data. The main focus is to extract important data from the database, clean the formatting, and visualize it into an interactive Power BI dashboard so it can be easily read by business owners or the management team.

## Tools & Dataset
* **Database:** SQL Server / T-SQL (For data exploration and extraction).
* **Data Visualization:** Microsoft Power BI (For creating the interactive dashboard).
* **Dataset Source:** [Kaggle - SQL Practice Dataset](https://www.kaggle.com/datasets/nudratabbas/sql-practice-dataset-1-easy-queries)

---

## Workflow & Technical Steps

The workflow is divided into several stages based on the `query_retail_sales.sql` and `.pbix` files in this repository:

### 1. Data Exploration & Extraction (SQL)
* **Basic EDA:** Inspected the first 10 rows of the `customers`, `orders`, and `products` tables using `SELECT TOP 10` to understand the column structures. I also confirmed that the dataset from Kaggle is already clean and ready to use (no missing values or duplicates).
* **Cleaning Number Formats:** Used the `CAST(... AS DECIMAL(18,2))` function when calculating total revenue to keep the numbers clean (limiting it to 2 decimal places).
* **Basic Analysis:** Utilized `GROUP BY` and `COUNT` to summarize total orders by city, payment method, and customer age.
* **Finding VIP Customers:** Combined multiple tables using **Multiple JOINs** to find the Top 5 customers with the highest total spending.

### 2. Data Modeling & Visualization (Power BI)
* **Table Relationships:** Connected the transaction table (`orders`) with the `customers` and `products` tables using **One-to-Many** relationships.
* **Writing DAX Formulas:** Wrote basic DAX measures to display Total Revenue, Total Orders, Total Customers, and Total Quantity on the dashboard.
* **Dashboard Design:** Designed the dashboard using a professional **Dark Mode** theme, split into two pages:
  * **Overview Page:** To view a quick summary of the store's performance.
  * **Details Page:** A granular tabular grid to look up specific transaction histories.

---

## Key Business Insights

Based on the SQL query outputs and the dashboard visual charts, here are the main findings:

1. **Product Category Performance:** The **'Home'** ($473,002.14) and **'Sports'** ($403,963.89) categories are the biggest revenue drivers for the store. On the other hand, **'Electronics'** sits at the bottom with a revenue of only around $208,470.02.
2. **Most Active Cities:** The highest number of transactions occurred in **Sheffield** (555 orders) and **Birmingham** (554 orders).
3. **Customer Payment Preferences:** Payment method usage is very balanced between **Cash** (1,362 orders), **Card** (1,345 orders), and **Online** (1,293 orders). This shows that customers are comfortable using any of the available payment options.
4. **VIP Customer (Top Spender):** The customer with ID `C0299`, residing in Birmingham, is the highest spender, reaching a total checkout value of **$5,124.21**.

---
## Contact
Thank you for visiting this repository! I am highly open to receiving constructive feedback or suggestions to help improve my skills in data analytics.
* **LinkedIn:** [https://www.linkedin.com/in/mabyanthorif/]
