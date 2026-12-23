/*
===============================================================================
PROJECT: SALES QUANTITY CONTRIBUTION BY COUNTRY
===============================================================================

Purpose:
    Analyze the quantity of products sold across different countries
    and determine each country's contribution to total quantity sold.

Key Metrics:
    - Total Quantity Sold by Country
    - Overall Quantity Sold
    - Percentage Contribution by Country

SQL Techniques:
    - Common Table Expressions (CTEs)
    - Aggregate Functions (SUM)
    - Window Functions (SUM OVER)
    - LEFT JOIN
    - Percentage Calculations
    - NULL Handling (NULLIF)
    - Data Formatting

===============================================================================
*/


-- =============================================================================
-- STEP 1: CALCULATE TOTAL QUANTITY SOLD BY COUNTRY
-- =============================================================================

-- Aggregate sales transactions by customer country.
-- Each row represents the total quantity of products sold in one country.

WITH country_sales AS
(
    SELECT
        c.country,

        -- Calculate the total quantity of products sold in each country.
        SUM(s.quantity) AS total_qty

    FROM gold.sales_fact AS s

    -- Retrieve customer country information for each sales transaction.
    LEFT JOIN gold.customers_dim AS c
        ON c.customer_key = s.customer_key

    -- Exclude records with missing or unavailable country information.
    WHERE 
        c.country IS NOT NULL
        AND LOWER(TRIM(c.country)) <> 'n/a'

    -- Group sales transactions by country.
    GROUP BY c.country
)


-- =============================================================================
-- STEP 2: CALCULATE OVERALL QUANTITY AND COUNTRY CONTRIBUTION
-- =============================================================================

SELECT
    country,
    total_qty,

    -- Calculate total quantity sold across all countries.
    SUM(total_qty) OVER () AS overall_qty,

    -- Calculate each country's percentage contribution
    -- to the overall quantity sold.
    -- Formula: (Country Quantity / Overall Quantity) * 100
    CONCAT(
        ROUND(
            total_qty * 100.0
            / NULLIF(SUM(total_qty) OVER (), 0),
            2
        ), ' ',
        '%'
    ) AS percent_contribution

FROM country_sales 

-- Rank countries by total quantity sold, highest first.
ORDER BY
    total_qty DESC;
