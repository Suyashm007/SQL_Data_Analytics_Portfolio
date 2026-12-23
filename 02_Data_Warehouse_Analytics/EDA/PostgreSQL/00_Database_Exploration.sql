/*
===============================================================================
EXPLORATORY DATA ANALYSIS (EDA)
===============================================================================

Purpose:
    Explore customer, product, and sales data to identify key business
    insights and understand the overall dataset.

Analysis Covered:

    1. CUSTOMER DEMOGRAPHICS
       - Total customers by country
       - Total customers by gender

    2. PRODUCT ANALYSIS
       - Number of products per category
       - Average product cost per category

    3. SALES ANALYSIS
       - Total revenue per category
       - Total revenue per customer
       - Distribution of sold quantities per country

SQL Techniques:
    - Aggregate Functions
    - GROUP BY
    - ORDER BY
    - COUNT()
    - SUM()
    - AVG()
    - ROUND()
    - LEFT JOIN
    - CONCAT()

===============================================================================
*/


-- ============================================================================
-- 1. CUSTOMER DEMOGRAPHICS
-- ============================================================================

-- STEP 1: Total number of customers per country

SELECT
    country,
    COUNT(customer_key) AS total_customers

FROM gold.customers_dim

GROUP BY country

ORDER BY total_customers DESC;


-- STEP 2: Total number of customers per gender

SELECT
    gender,
    COUNT(customer_key) AS total_customers

FROM gold.customers_dim

GROUP BY gender

ORDER BY total_customers DESC;


-- ============================================================================
-- 2. PRODUCT ANALYSIS
-- ============================================================================

-- STEP 3: Number of products per category

SELECT
    category,
    COUNT(product_key) AS total_products

FROM gold.products_dim

GROUP BY
    category

ORDER BY
    total_products DESC;


-- STEP 4: Average product cost per category

SELECT
    category,
    TO_CHAR(AVG(cost), 'FM$999,999.00') AS avg_cost

FROM gold.products_dim

GROUP BY category

HAVING category IS NOT NULL

ORDER BY avg_cost DESC;


-- ============================================================================
-- 3. SALES ANALYSIS
-- ============================================================================

-- STEP 5: Total revenue generated per product category

SELECT
    p.category,
    SUM(s.sales_amount) AS total_sales

FROM gold.sales_fact AS s

LEFT JOIN gold.products_dim AS p
    ON s.product_key = p.product_key

GROUP BY p.category

ORDER BY total_sales DESC;


-- STEP 6: Total revenue generated per customer

SELECT
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS full_name,
    c.gender,
    SUM(s.sales_amount) AS total_sales

FROM gold.sales_fact AS s

LEFT JOIN gold.customers_dim AS c
    ON c.customer_key = s.customer_key

GROUP BY
    c.customer_id,
    c.first_name,
    c.last_name,
    c.gender

ORDER BY
    total_sales DESC;


-- STEP 7: Distribution of sold quantities per country

SELECT
    c.country,
    SUM(s.quantity) AS total_quantity

FROM gold.sales_fact AS s

LEFT JOIN gold.customers_dim AS c
    ON c.customer_key = s.customer_key

GROUP BY c.country

ORDER BY total_quantity DESC;
