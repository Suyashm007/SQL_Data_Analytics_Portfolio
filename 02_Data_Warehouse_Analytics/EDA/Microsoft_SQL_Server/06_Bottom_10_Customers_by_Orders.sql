
/*
===============================================================================
BOTTOM 10 CUSTOMERS BY NUMBER OF ORDERS
===============================================================================

Purpose:
    Identify the ten customers who have placed the least number of orders.

Highlights:
    1. Retrieve customer names and gender.
    2. Count the number of orders placed by each customer.
    3. Identify the bottom 10 customers based on order frequency.

SQL Techniques:
    - LEFT JOIN
    - COUNT()
    - GROUP BY
    - ORDER BY
    - LIMIT
    - CONCAT()

===============================================================================
*/


-- ============================================================================
-- 1. CUSTOMER ORDER ANALYSIS
-- ============================================================================
-- Calculate the total number of orders placed by each customer.

SELECT TOP (10)
    c.customer_key,
    CONCAT(c.first_name, ' ', c.last_name) AS full_name,
    c.gender,

    -- Using DISTINCT To count only the unique order numbers.  
    COUNT(DISTINCT s.order_number) AS total_orders

FROM gold.sales_fact AS s

LEFT JOIN gold.customers_dim AS c
    ON c.customer_key = s.customer_key

GROUP BY
    c.customer_key,
    c.first_name,
    c.last_name,
    c.gender

-- ============================================================================
-- 2. FINAL OUTPUT
-- ============================================================================
-- Retrieve the ten customers with the lowest order frequency.

ORDER BY total_orders ASC

;
