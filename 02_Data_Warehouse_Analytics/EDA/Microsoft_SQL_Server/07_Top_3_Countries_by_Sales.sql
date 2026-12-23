/*
===============================================================================
TOP 3 COUNTRIES BY SALES
===============================================================================

Purpose:
    Identify the top-performing countries based on total sales revenue.

Highlights:
    1. Calculate total sales for each country.
    2. Rank countries based on total sales in descending order.
    3. Retrieve the top 3 ranked countries.

SQL Techniques:
    - LEFT JOIN
    - SUM()
    - GROUP BY
    - RANK() Window Function
    - CTE (Common Table Expression)
    - WHERE

===============================================================================
*/


-- ============================================================================
-- 1. COUNTRY-LEVEL SALES AGGREGATION AND RANKING
-- ============================================================================
-- Calculate total sales per country and rank countries based on revenue.

WITH sales_cal AS
(
    SELECT
        c.country,
        SUM(s.sales_amount) AS total_sales,

        RANK() OVER(
            ORDER BY SUM(s.sales_amount) DESC
        ) AS country_rank

    FROM gold.sales_fact AS s

    LEFT JOIN gold.customers_dim AS c
        ON s.customer_key = c.customer_key

    GROUP BY c.country
)

-- ============================================================================
-- 2. FINAL OUTPUT
-- ============================================================================
-- Retrieve the top 3 countries based on their sales ranking.

SELECT
    country,
    total_sales,
    country_rank

FROM sales_cal

WHERE country_rank <= 3

ORDER BY country_rank;
