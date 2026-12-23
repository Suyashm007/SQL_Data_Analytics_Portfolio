/*
===============================================================================
PROJECT: CUMULATIVE SALES & MOVING AVERAGE ANALYSIS
===============================================================================

Purpose:
    Analyze monthly sales performance using cumulative sales and
    moving average calculations.

Key Metrics:
    - Total monthly sales
    - Running total of sales within each year
    - Average selling price per month
    - Cumulative moving average of monthly average prices

SQL Techniques:
    - Aggregate Functions
    - Window Functions
    - SUM() OVER()
    - AVG() OVER()
    - PARTITION BY
    - ORDER BY
    - Subqueries
    - Date and Time Functions

===============================================================================
*/

-- =============================================================================
-- STEP 1: CALCULATE MONTHLY SALES AND PRICE METRICS
-- =============================================================================

SELECT
    year,

    -- Convert numeric month into its full name
    MONTHNAME(STR_TO_DATE(LPAD(month, 2, '0'), '%m')) AS month,

    -- Format monthly sales and cumulative sales as currency
    CONCAT('$', FORMAT(total_sales, 0)) AS total_sales,
    CONCAT('$', FORMAT(running_total_sales, 0)) AS running_total_sales,

    -- Format average price and moving average as currency
    CONCAT('$', FORMAT(avg_price, 0)) AS avg_price,
    CONCAT('$', FORMAT(moving_avg, 0)) AS moving_avg

FROM
(
    SELECT
        YEAR(order_date) AS year,
        MONTH(order_date) AS month,

        -- Calculate total sales for each month
        SUM(sales_amount) AS total_sales,

        -- Calculate cumulative sales within each year
        SUM(SUM(sales_amount)) OVER (
            PARTITION BY YEAR(order_date)
            ORDER BY
                YEAR(order_date),
                MONTH(order_date)
        ) AS running_total_sales,

        -- Calculate average selling price for each month
        AVG(price) AS avg_price,

        -- Calculate cumulative moving average of monthly average prices
        AVG(AVG(price)) OVER (
            PARTITION BY YEAR(order_date)
            ORDER BY
                YEAR(order_date),
                MONTH(order_date)
        ) AS moving_avg

    FROM gold.sales_fact

    -- Exclude records with missing order dates
    WHERE order_date IS NOT NULL

    -- Aggregate sales and prices at the monthly level
    GROUP BY
        YEAR(order_date),
        MONTH(order_date)

) AS monthly_metrics

-- Display results chronologically
ORDER BY
    YEAR;
