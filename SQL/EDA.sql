-- =============================================
-- RETAIL SALES ANALYSIS
-- Exploratory Data Analysis (EDA)
-- =============================================

-- Select the retail sales database.
USE retail_sales_db;

-- Examine the table structure.
DESCRIBE retail_transactions;

-- Preview the first 10 transaction records.
SELECT *
FROM retail_transactions
LIMIT 10;

-- Identify the date range of the dataset.
SELECT
    MIN(date) AS start_date,
    MAX(date) AS end_date
FROM retail_transactions;

-- =============================================
-- DATA QUALITY ANALYSIS
-- =============================================

-- Check missing values in important columns.
SELECT
    COUNT(*) - COUNT(transaction_id) AS missing_transactions,
    COUNT(*) - COUNT(sku) AS missing_sku,
    COUNT(*) - COUNT(item) AS missing_items,
    COUNT(*) - COUNT(qty) AS missing_quantity,
    COUNT(*) - COUNT(invoice_date) AS missing_invoice_dates,
    COUNT(*) - COUNT(unit_price) AS missing_prices,
    COUNT(*) - COUNT(customer_id) AS missing_customer_ids,
    COUNT(*) - COUNT(country) AS missing_countries
FROM retail_transactions;

-- Check for duplicate transaction records.
SELECT
    transaction_id,
    sku,
    item,
    qty,
    invoice_date,
    unit_price,
    customer_id,
    country,
    COUNT(*) AS duplicate_count
FROM retail_transactions
GROUP BY
    transaction_id,
    sku,
    item,
    qty,
    invoice_date,
    unit_price,
    customer_id,
    country
HAVING COUNT(*) > 1;

-- =============================================
-- TRANSACTION TYPE ANALYSIS
-- =============================================

-- Analyze transaction categories and their percentage contribution.
SELECT
    event_type,
    COUNT(*) AS total_records,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM retail_transactions), 2
    ) AS percentage
FROM retail_transactions
GROUP BY event_type
ORDER BY total_records DESC;

-- =============================================
-- SALES AND REVENUE ANALYSIS
-- =============================================

-- Calculate overall sales and revenue metrics.
SELECT
    ROUND(SUM(gross_sales), 2) AS total_gross_sales,
    ROUND(SUM(return_amount), 2) AS total_return_amount,
    ROUND(SUM(net_sales), 2) AS total_net_sales,
    SUM(CASE WHEN event_type = 'Sale' THEN qty ELSE 0 END) 
        AS total_units_sold,
    COUNT(DISTINCT CASE WHEN event_type = 'Sale'
        THEN transaction_id END) AS total_orders
FROM retail_transactions;


-- Calculate average order value and return value percentage.
SELECT
    ROUND(
        SUM(gross_sales) /
        NULLIF(COUNT(DISTINCT CASE
            WHEN event_type = 'Sale'
            THEN transaction_id END), 0), 2
    ) AS average_order_value,

    ROUND(
        SUM(return_amount) * 100.0 /
        NULLIF(SUM(gross_sales), 0), 2
    ) AS return_value_percentage,

    ROUND(
        SUM(net_sales) * 100.0 /
        NULLIF(SUM(gross_sales), 0), 2
    ) AS net_sales_percentage
FROM retail_transactions;


-- Analyze monthly sales performance.
SELECT
    year,
    month,
    month_name,
    ROUND(SUM(net_sales), 2) AS monthly_revenue
FROM retail_transactions
GROUP BY year, month, month_name
ORDER BY year, month;


-- Calculate month-over-month revenue growth.
WITH monthly_sales AS (
    SELECT
        year,
        month,
        month_name,
        SUM(net_sales) AS revenue
    FROM retail_transactions
    GROUP BY year, month, month_name
),
previous_sales AS (
    SELECT *,
        LAG(revenue) OVER (ORDER BY year, month)
            AS previous_revenue
    FROM monthly_sales
)
SELECT
    year,
    month_name,
    ROUND(revenue, 2) AS current_revenue,
    ROUND(previous_revenue, 2) AS previous_revenue,
    ROUND(
        (revenue - previous_revenue) * 100.0 /
        NULLIF(previous_revenue, 0), 2
    ) AS mom_growth_percentage
FROM previous_sales
ORDER BY year, month;


-- Identify the highest revenue-generating weekdays.
SELECT
    day_name,
    ROUND(SUM(net_sales), 2) AS total_revenue
FROM retail_transactions
GROUP BY day_name
ORDER BY total_revenue DESC;

-- Identify peak sales hours.
SELECT
    hour,
    ROUND(SUM(net_sales), 2) AS total_revenue
FROM retail_transactions
GROUP BY hour
ORDER BY hour;

-- Identify the top 10 revenue-generating products.
SELECT
    sku,
    MAX(item) AS product_name,
    ROUND(SUM(net_sales), 2) AS total_revenue
FROM retail_transactions
GROUP BY sku
ORDER BY total_revenue DESC
LIMIT 10;

-- Identify the top 10 best-selling products by quantity.
SELECT
    sku,
    MAX(item) AS product_name,
    SUM(qty) AS total_units_sold
FROM retail_transactions
WHERE event_type = 'Sale'

GROUP BY sku
ORDER BY total_units_sold DESC
LIMIT 10;

-- Examine unusual product codes and their descriptions.
SELECT
    sku,
    item,
    event_type,
    COUNT(*) AS total_records,
    ROUND(SUM(net_sales), 2) AS total_revenue
FROM retail_transactions
WHERE sku IN ('DOT', '22423', '84879')
GROUP BY sku, item, event_type
ORDER BY sku, total_records DESC;


-- Identify top revenue-generating merchandise products.
SELECT
    sku,
    MAX(CASE WHEN event_type = 'Sale'
        THEN item END) AS product_name,
    ROUND(SUM(net_sales), 2) AS total_revenue
FROM retail_transactions
WHERE sku <> 'DOT'
GROUP BY sku
HAVING SUM(gross_sales) > 0
ORDER BY total_revenue DESC
LIMIT 10;


-- Identify products with the highest return value.
SELECT
    sku,
    MAX(CASE WHEN event_type = 'Sale'
        THEN item END) AS product_name,
    ROUND(SUM(gross_sales), 2) AS gross_revenue,
    ROUND(SUM(return_amount), 2) AS total_returns,
    ROUND(
        SUM(return_amount) * 100.0 /
        NULLIF(SUM(gross_sales), 0), 2
    ) AS return_percentage
FROM retail_transactions
-- Exclude identified non-merchandise entries.
WHERE sku NOT IN (
    'DOT', 'M', 'BANK CHARGES', 'D', 'ADJUST',
    'S', 'ADJUST2', 'POST', 'B', 'C2'
)
GROUP BY sku
HAVING SUM(gross_sales) > 0
    AND SUM(return_amount) > 0
ORDER BY total_returns DESC
LIMIT 10;


-- Analyze revenue and order volume across countries.
SELECT
    country,
    ROUND(SUM(net_sales), 2) AS total_revenue,
    COUNT(DISTINCT CASE WHEN event_type = 'Sale'
        THEN transaction_id END) AS total_orders,
    ROUND(
        SUM(net_sales) * 100.0 /
        NULLIF((SELECT SUM(net_sales)
                FROM retail_transactions), 0), 2
    ) AS revenue_percentage
FROM retail_transactions
GROUP BY country
ORDER BY total_revenue DESC;


-- Identify the top 10 revenue-generating customers.
SELECT
    customer_id,
    ROUND(SUM(net_sales), 2) AS total_revenue,
    COUNT(DISTINCT CASE WHEN event_type = 'Sale'
        THEN transaction_id END) AS total_orders
FROM retail_transactions
WHERE customer_id IS NOT NULL
GROUP BY customer_id
ORDER BY total_revenue DESC
LIMIT 10;


-- Calculate the repeat customer rate.
WITH customer_orders AS (
    SELECT
        customer_id,
        COUNT(DISTINCT transaction_id) AS total_orders
    FROM retail_transactions
    WHERE customer_id IS NOT NULL
        AND event_type = 'Sale'
    GROUP BY customer_id
)
SELECT
    COUNT(*) AS total_customers,
    SUM(CASE WHEN total_orders > 1 THEN 1 ELSE 0 END)
        AS repeat_customers,
    ROUND(
        SUM(CASE WHEN total_orders > 1 THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS repeat_customer_rate
FROM customer_orders;

SELECT DISTINCT sku, item
FROM retail_transactions
WHERE sku IN ('B', 'C2');
