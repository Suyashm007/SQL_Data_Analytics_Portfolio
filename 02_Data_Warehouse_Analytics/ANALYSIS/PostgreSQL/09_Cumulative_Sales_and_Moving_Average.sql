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
    TO_CHAR(TO_DATE(month::TEXT, 'MM'), 'FMMonth') AS month,

    -- Format monthly sales and cumulative sales as currency
    TO_CHAR(total_sales, 'FM$999,999,999') AS total_sales,
    TO_CHAR(running_total_sales, 'FM$999,999,999') AS running_total_sales,

    -- Format average price and moving average as currency
    TO_CHAR(avg_price, 'FM$999,999,999') AS avg_price,
    TO_CHAR(moving_avg, 'FM$999,999,999') AS moving_avg

FROM
(
    SELECT
        EXTRACT(YEAR FROM order_date) AS year,
        EXTRACT(MONTH FROM order_date) AS month,

        -- Calculate total sales for each month
        SUM(sales_amount) AS total_sales,

        -- Calculate cumulative sales within each year
        SUM(SUM(sales_amount)) OVER (
            PARTITION BY EXTRACT(YEAR FROM order_date)
            ORDER BY
                EXTRACT(YEAR FROM order_date),
                EXTRACT(MONTH FROM order_date)
        ) AS running_total_sales,

        -- Calculate average selling price for each month
        AVG(price) AS avg_price,

        -- Calculate cumulative moving average of monthly average prices
        AVG(AVG(price)) OVER (
            PARTITION BY EXTRACT(YEAR FROM order_date)
            ORDER BY
                EXTRACT(YEAR FROM order_date),
                EXTRACT(MONTH FROM order_date)
        ) AS moving_avg

    FROM gold.sales_fact

    -- Exclude records with missing order dates
    WHERE order_date IS NOT NULL

    -- Aggregate sales and prices at the monthly level
    GROUP BY
        EXTRACT(YEAR FROM order_date),
        EXTRACT(MONTH FROM order_date)

) AS monthly_metrics

-- Display results chronologically
ORDER BY
    YEAR;
