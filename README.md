# Retail Sales Analysis    Using Python, SQL and Power BI

## Project Overview

This project focuses on understanding the sales performance of an online retail business using historical transaction data. The main goal is to identify sales trends, understand customer purchasing behaviour, evaluate product performance, and analyse the impact of returns on overall revenue.

I used Python to clean and prepare the raw data, MySQL to perform exploratory data analysis, and Power BI to build an interactive dashboard that presents the findings in an easy-to-understand format.

The project covers the complete data analysis workflow, from working with raw data to generating meaningful business insights.

## Business Objectives

The main objectives of this project are to:

- Understand the overall sales performance of the business.
- Identify the products generating the highest revenue.
- Analyse monthly, daily, and hourly sales patterns.
- Identify the countries contributing the most to total sales.
- Understand customer purchasing behaviour and repeat purchases.
- Evaluate product returns and their impact on revenue.
- Provide recommendations based on the findings.

## Dataset Information

The dataset used in this project is a subset of the Online Retail II dataset, which contains historical transactions from a UK-based online retail business.

| Description | Details |
|---|---|
| Original records used | 250,322 |
| Cleaned records | 247,363 |
| Original columns | 8 |
| Final columns | 21 |
| Date range | December 2009 – June 2010 |
| Countries | 32 |
| Currency | British Pound (£) |

The original dataset contains invoice numbers, product codes, product descriptions, quantities, invoice dates, unit prices, customer IDs, and countries.

## Tools and Technologies

| Tool | Purpose |
|---|---|
| Python | Data cleaning and transformation |
| Pandas | Data manipulation and preprocessing |
| NumPy | Conditional calculations and feature creation |
| Jupyter Notebook | Data exploration and documentation |
| MySQL | Exploratory data analysis |
| Power BI | Interactive dashboard and data visualization |
| DAX | Business metrics and KPI calculations |
| Git & GitHub | Version control and project sharing |

## Project Workflow

Raw Dataset → Python Data Cleaning → Cleaned Dataset → MySQL Analysis → Power BI Dashboard → Business Insights

## 1. Data Cleaning and Preparation

The raw dataset contained missing values, duplicate records, inconsistent product descriptions, cancellations, and adjustment transactions. Before performing the analysis, I prepared the data using Python to improve its quality and consistency.

The following steps were performed:

- Renamed columns to make them easier to understand and use.
- Checked data types, missing values, and duplicate records.
- Recovered missing product descriptions using available descriptions associated with the same product code.
- Labelled unresolved product descriptions as Unknown Product.
- Retained records with missing customer IDs because these transactions still contribute to sales performance.
- Classified customers as identified or unidentified.
- Classified transactions into sales, cancellations, possible returns, and adjustments.
- Removed duplicate records.
- Created separate date and time columns.
- Extracted year, month, quarter, day, and hour for time-based analysis.
- Calculated gross sales, return amounts, and net sales.

After completing the cleaning process, the final dataset contained 247,363 records and 21 columns.

The cleaned dataset was exported as a CSV file for further analysis in MySQL.

## 2. Exploratory Data Analysis Using SQL

The cleaned dataset was imported into a MySQL database named `retail_sales_db`.

SQL was used to explore the data and answer business-related questions that could help understand the performance of the retail business.

### Overall Sales Analysis

Calculated total gross sales, net sales, return amounts, total orders, units sold, average order value, and return value rate.

### Time-Based Analysis

Analysed sales across different months, days of the week, and hours of the day to identify periods with higher and lower sales activity.

Month-over-month changes were also calculated to understand how sales performance changed over time.

### Product Analysis

Identified the products generating the highest revenue, products with the highest sales quantities, and products contributing significantly to return amounts.

Non-product codes, such as administrative charges and adjustments, were excluded from product rankings where appropriate.

### Geographic Analysis

Compared sales performance across different countries to understand which markets contribute the most revenue.

### Customer Analysis

Analysed customer spending, repeat purchases, and one-time purchases. Transactions with missing customer IDs were also examined to understand the limitations of customer-level analysis.

### Return Analysis

Evaluated the financial impact of cancellations and returns and identified products with relatively high return values.

SQL concepts used in this project include aggregate functions, conditional expressions, GROUP BY, HAVING, Common Table Expressions (CTEs), and window functions.

## 3. Power BI Dashboard

An interactive Power BI dashboard was created to present the key findings in a single view.

The dashboard allows users to explore sales performance using date and country filters without having to execute SQL queries manually.

### Dashboard Preview

![Retail Sales Dashboard](images/retail_sales_dashboard.png)

### Dashboard Features

- Six KPI cards displaying important business metrics.
- Monthly net sales trend.
- Top five countries by net sales.
- Product performance by net sales.
- Transaction records by customer identification status.
- Sales and returns distribution.
- Hourly net sales performance.
- Interactive date and country slicers.
- Product information through tooltips.

## Key Performance Indicators

| KPI | Value |
|---|---:|
| Gross Sales | £4,800,040.31 |
| Net Sales | £4,516,786.30 |
| Total Returns | £283,254.01 |
| Total Orders | 10,001 |
| Total Units Sold | 2,806,081 |
| Average Order Value | £479.96 |
| Return Value Rate | 5.90% |

Gross sales represent the value of transactions classified as sales before deducting returns.

Net sales are calculated by subtracting the recorded return amount from gross sales.

Average order value is calculated by dividing gross sales by the number of distinct sales invoices.

The return value rate represents the percentage of gross sales deducted as returns.

## Key Business Insights

### 1. The United Kingdom is the largest market

The United Kingdom generated approximately £3.88 million in net sales, contributing 85.87% of the total net sales.

This shows that the business is highly dependent on its domestic market. Other countries contribute additional revenue but represent a much smaller share of overall sales.

### 2. December recorded the highest monthly sales

December 2009 generated approximately £796,649 in net sales, making it the highest-performing month within the analysed period.

Holiday shopping may have contributed to this performance, although additional historical data would be required to confirm seasonal patterns.

### 3. A small number of products contribute significant revenue

The White Hanging Heart T-Light Holder was the highest-performing product by net sales, generating approximately £84,668.

Identifying such products can help the business make better inventory and promotional decisions.

### 4. Repeat customers are important to the business

Approximately 56.87% of identified purchasing customers placed more than one order during the analysed period.

This indicates that repeat purchases are an important part of customer activity and highlights an opportunity to improve customer retention.

### 5. Returns reduce overall revenue

The recorded return amount was approximately £283,254, representing 5.90% of gross sales.

Monitoring products with high return values could help the business identify potential issues and reduce revenue losses.

### 6. Sales activity varies throughout the day

Thursday recorded the highest aggregate net sales among the days of the week, while 12 PM was the highest-performing hour.

These findings could support decisions related to staffing, promotional timing, and operational planning.

### 7. Missing customer information affects customer analysis

Approximately 22.37% of transaction records did not contain a customer ID.

Although these records contribute to sales revenue, they cannot be reliably linked to individual customers. This limits the accuracy and completeness of customer behaviour analysis.

## Business Recommendations

Based on the analysis, the following recommendations can be considered:

- Maintain sufficient inventory for high-performing products to reduce the risk of stock shortages.
- Explore opportunities in international markets to reduce dependence on the United Kingdom.
- Introduce customer loyalty and retention initiatives to encourage repeat purchases.
- Investigate products with high return values to identify potential quality or fulfilment issues.
- Plan staffing and promotional activities around periods of higher sales activity.
- Improve customer data collection to support more accurate customer segmentation and targeted marketing.

These recommendations are based on the observed historical data and would require further business validation before implementation.

## Repository Structure

    Retail-Sales-Analysis/
    |
    |-- Dataset/
    |   |-- Raw/
    |   |   |-- raw_data.csv
    |   |-- Cleaned/
    |       |-- raw_data.csv
    |
    |-- Python/
    |   |-- Retail Data Cleaning.ipynb
    |
    |-- SQL/
    |   |-- EDA.sql
    |
    |-- Power BI/
    |   |-- Retail_Sales_Dashboard.pbix
    |
    |-- images/
    |   |-- retail_sales_dashboard.png
    |
    |-- .gitignore
    |-- README.md

## How to Run This Project

1. Clone or download this repository.
2. Install Python along with Pandas, NumPy, and Jupyter Notebook.
3. Open the notebook inside the Python folder.
4. Run the notebook from the Python directory to clean and transform the raw dataset.
5. Create a MySQL database named `retail_sales_db`.
6. Import the cleaned CSV into a table named `retail_transactions` with appropriate column data types.
7. Execute the queries available in `SQL/EDA.sql`.
8. Open the Power BI dashboard using Power BI Desktop.
9. Update the MySQL connection settings according to your local environment if you want to refresh the data.

The dashboard screenshot is also available for users who do not have Power BI Desktop installed.

## Project Limitations

- The project uses a subset of the original dataset rather than the complete Online Retail II dataset.
- June 2010 contains incomplete monthly data, which affects direct month-over-month comparisons.
- Missing customer IDs limit customer-level analysis.
- The dataset does not provide detailed reasons for product returns.
- Identical records were treated as duplicates, although some may represent legitimate repeated purchases.
- Product costs and operating expenses are unavailable, so profitability and profit margins cannot be calculated.

## Dataset Source and Attribution

- Dataset: Online Retail II
- Source: UCI Machine Learning Repository
- Dataset link: https://archive.ics.uci.edu/dataset/502/online+retail+ii

This project uses a subset of the original dataset. The data has been cleaned, transformed, and enriched with additional features for analytical purposes.

## Conclusion

This project demonstrates how raw retail transaction data can be converted into meaningful business insights through data cleaning, SQL analysis, and interactive visualization.

Working on this project helped me develop practical skills in handling real-world data, dealing with missing values, calculating business metrics, identifying sales patterns, and communicating analytical findings through dashboards.

The final dashboard provides a clear overview of sales performance, customer behaviour, product performance, and returns, helping users understand the business from multiple perspectives.

## 👤 Author

**Sanjay Kumar Mandal**

Data Analyst | SQL | Data Analytics

[LinkedIn](https://www.linkedin.com/in/sanjay-kumar-a75336294) • [GitHub]()

## ⭐ Project Purpose

This project was created as part of a data analytics portfolio to demonstrate practical SQL, Python, and Power BI skills used in real business environments.