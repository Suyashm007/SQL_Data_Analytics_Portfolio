-- Dialect: Microsoft SQL Server 2019+
-- Review execution compatibility for your installed database version.

/*
===============================================================================
CITY-WISE FEVER & COLD OUT-OF-STOCK ANALYSIS
===============================================================================


Objective:
    Identify Fever & Cold products marked as Out of Stock during
    September-October 2026 and evaluate their impact across different cities.

Analysis Period:
    1 September 2026 - 31 October 2026

Key Metrics:
    1. Orders Affected:
       Number of distinct orders containing out-of-stock products.

    2. Units Lost:
       Total quantity of products marked as Out of Stock.

Business Rules:
    1. Only Fever & Cold products are considered.
    2. Only order items marked as 'Out of Stock' are included.
    3. Only orders placed during September-October 2026 are considered.
    4. Only city-product combinations with at least 5 affected orders
       are included.

===============================================================================
*/


-- ============================================================================
-- MAIN ANALYSIS: CITY-WISE PRODUCT AVAILABILITY IMPACT
-- ============================================================================

SELECT
    c.city_name,

    -- Identify the Fever & Cold product that was out of stock.
    p.product_name AS fever_and_cold_product,

    -- Count unique orders affected by the product's unavailability.
    COUNT(DISTINCT o.order_id) AS orders_affected,

    -- Calculate the total quantity of out-of-stock units.
    SUM(oi.quantity) AS units_lost

FROM cities AS c

-- Connect cities with their customers.
LEFT JOIN customers AS cu
    ON c.city_id = cu.city_id

-- Retrieve orders placed by customers in each city.
LEFT JOIN orders AS o
    ON cu.customer_id = o.customer_id

-- Identify individual products included in each order.
LEFT JOIN order_items AS oi
    ON o.order_id = oi.order_id

-- Retrieve product details, including product name and category.
LEFT JOIN products AS p
    ON oi.product_id = p.product_id


-- ============================================================================
-- FILTER: IDENTIFY RELEVANT OUT-OF-STOCK ORDERS
-- ============================================================================

WHERE
    -- Consider only products marked as Out of Stock.
    oi.item_status = 'Out of Stock'

    -- Restrict the analysis to Fever & Cold products.
    AND p.category = 'Fever & Cold'

    -- Include orders from September 2026 onwards.
    AND o.order_datetime >= '2026-09-01'

    -- Exclude orders placed on or after 1 November 2026.
    AND o.order_datetime < '2026-11-01'


-- ============================================================================
-- AGGREGATION: CALCULATE IMPACT BY CITY AND PRODUCT
-- ============================================================================

GROUP BY
    c.city_name,
    p.product_name


-- ============================================================================
-- FILTER AGGREGATED RESULTS
-- ============================================================================

HAVING
    -- Retain city-product combinations with at least 5 affected orders.
    COUNT(DISTINCT o.order_id) >= 5


-- ============================================================================
-- FINAL OUTPUT: RANK BY NUMBER OF AFFECTED ORDERS
-- ============================================================================

ORDER BY orders_affected DESC;