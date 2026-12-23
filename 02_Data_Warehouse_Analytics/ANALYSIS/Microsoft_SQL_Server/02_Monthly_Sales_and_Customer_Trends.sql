/*
===============================================================================
PROJECT: MONTHLY SALES & CUSTOMER TRENDS
===============================================================================

Purpose:
    Analyze monthly sales performance and customer activity over time.

Key Metrics:
    - Total monthly sales
    - Previous month's sales
    - Month-over-month sales difference
    - Total monthly customers
    - Previous month's customers
    - Month-over-month customer difference

SQL Techniques:
    - Common Table Expressions (CTEs)
    - Aggregate Functions
    - Window Functions (LAG)
    - Date and Time Functions
    - Data Formatting

===============================================================================
*/

-- =============================================================================
-- STEP 1: CALCULATE MONTHLY SALES AND CUSTOMER METRICS
-- =============================================================================

WITH monthly_metrics AS
(
    SELECT
        YEAR(order_date) AS year,
        MONTH(order_date) AS month,

        -- Calculate total sales for each month
        SUM(sales_amount) AS total_sales,

        -- Retrieve the previous month's sales
        LAG(SUM(sales_amount)) OVER (ORDER BY year, month) AS prev_sales,

        -- Count distinct customers who purchased during the month
        COUNT(DISTINCT customer_key) AS total_customers,

        -- Retrieve the previous month's customer count
        LAG(COUNT(DISTINCT customer_key)) OVER (ORDER BY year, month) AS prev_customers

    FROM gold.sales_fact

    -- Group transactions by year and month
    WHERE order_date IS NOT NULL
    GROUP BY YEAR(order_date), MONTH(order_date)
)

-- =============================================================================
-- STEP 2: PRESENT MONTHLY PERFORMANCE AND MONTH-OVER-MONTH CHANGES
-- =============================================================================

SELECT
    year,

    -- Convert numeric month into its full name
    DATENAME(MONTH, DATEFROMPARTS(2000, month, 1)) AS month,

    -- Format sales values as currency
    FORMAT(total_sales, 'C0', 'en-US') AS total_sales,
    FORMAT(prev_sales, 'C0', 'en-US') AS prev_sales,

    -- Calculate the difference in sales compared to the previous month
    FORMAT(total_sales - prev_sales, 'C0', 'en-US') AS sales_diff,

    total_customers,
    prev_customers,

    -- Calculate the change in customer count compared to the previous month
    total_customers - prev_customers AS customer_diff

FROM monthly_metrics
ORDER BY year;
