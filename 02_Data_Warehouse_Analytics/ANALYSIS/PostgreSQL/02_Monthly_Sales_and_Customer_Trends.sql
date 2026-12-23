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
        EXTRACT(YEAR FROM order_date) AS year,
        EXTRACT(MONTH FROM order_date) AS month,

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
    GROUP BY YEAR,MONTH
)

-- =============================================================================
-- STEP 2: PRESENT MONTHLY PERFORMANCE AND MONTH-OVER-MONTH CHANGES
-- =============================================================================

SELECT
    year,

    -- Convert numeric month into its full name
    TO_CHAR(TO_DATE(month::TEXT, 'MM'), 'FMMonth') AS month,

    -- Format sales values as currency
    TO_CHAR(total_sales, 'FM$999,999,999') AS total_sales,
    TO_CHAR(prev_sales, 'FM$999,999,999') AS prev_sales,

    -- Calculate the difference in sales compared to the previous month
    TO_CHAR(total_sales - prev_sales, 'FM$999,999,999') AS sales_diff,

    total_customers,
    prev_customers,

    -- Calculate the change in customer count compared to the previous month
    total_customers - prev_customers AS customer_diff

FROM monthly_metrics
ORDER BY year;
