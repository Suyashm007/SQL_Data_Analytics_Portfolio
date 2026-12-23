/*
===============================================================================
TOP 3 PRODUCTS BY SALES IN EACH COUNTRY
===============================================================================

Purpose:
    Identify the three highest-revenue-generating products within each country.

Highlights:
    1. Retrieve country, product category, and product name.
    2. Calculate total sales for each product within each country.
    3. Rank products separately for each country.
    4. Retrieve the top 3 products per country.
    5. Exclude records where the country is 'n/a' and country is NULL

SQL Techniques:
    - LEFT JOIN
    - SUM()
    - GROUP BY
    - RANK() Window Function
    - PARTITION BY
    - CTE (Common Table Expression)
    - WHERE

===============================================================================
*/


-- ============================================================================
-- 1. COUNTRY-LEVEL PRODUCT SALES AND RANKING
-- ============================================================================
-- Calculate product revenue within each country and assign a ranking.

WITH product_ranking AS
(
    SELECT
        c.country,
		p.product_key,
        p.category,
        p.product_name,
        SUM(s.sales_amount) AS total_sales,

        -- Rank products independently within each country.
        RANK() OVER(
            PARTITION BY c.country
            ORDER BY SUM(s.sales_amount) DESC
        ) AS product_rank

    FROM gold.customers_dim AS c

    LEFT JOIN gold.sales_fact AS s
        ON c.customer_key = s.customer_key

    LEFT JOIN gold.products_dim AS p
        ON p.product_key = s.product_key

    GROUP BY
        c.country,
		p.product_key,
        p.category,
        p.product_name
)

-- ============================================================================
-- 2. FINAL OUTPUT
-- ============================================================================
-- Retrieve the top 3 revenue-generating products in each country.

SELECT
    country,
    category,
    product_name,
    total_sales,
    product_rank

FROM product_ranking

WHERE 
	product_rank <= 3
	AND country IS NOT NULL
    AND country <> 'n/a'

ORDER BY
    country,
    product_rank;
