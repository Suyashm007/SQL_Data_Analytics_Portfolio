-- Dialect: PostgreSQL
-- Review execution compatibility for your installed database version.

/*
===============================================================================
TOP 10 CITIES BY ORDER VOLUME
===============================================================================

Purpose:
    Analyze order distribution across different cities and identify
    the top 10 cities contributing the highest order volumes.

Key Metrics:
    1. Total orders placed in each city.
    2. Total orders across all cities.
    3. Percentage contribution of each city to overall orders.

Business Use:
    Identify cities with the highest order demand and understand
    their contribution to overall business order volume.

===============================================================================
*/


-- ============================================================================
-- STEP 1: Calculate total orders for each city
-- ============================================================================

WITH basic_info AS
(
    SELECT
        c.city_name,

        -- Count total orders placed in each city
        COUNT(o.order_id) AS city_orders

    FROM orders AS o

    LEFT JOIN customers AS cu
        ON o.customer_id = cu.customer_id

    LEFT JOIN cities AS c
        ON cu.city_id = c.city_id

    GROUP BY c.city_name
),


-- ============================================================================
-- STEP 2: Calculate overall orders and city-wise contribution
-- ============================================================================

final_info AS
(
    SELECT
        *,

        -- Calculate total orders across all cities
        SUM(city_orders) OVER() AS total_orders,

        -- Calculate each city's percentage contribution to total orders
        ROUND(
            (city_orders::NUMERIC / SUM(city_orders) OVER()) * 100,
            2
        ) AS percent_contribution

    FROM basic_info

    -- Rank cities by their order contribution and retain the top 10
    ORDER BY percent_contribution DESC
    LIMIT 10
)


-- ============================================================================
-- STEP 3: Format and display the final results
-- ============================================================================

SELECT
    city_name,

    -- Format order counts with thousand separators
    TO_CHAR(city_orders, '99,999') AS city_orders,

    TO_CHAR(total_orders, '9,99,999') AS total_orders,

    -- Display percentage contribution with a percentage symbol
    CONCAT(percent_contribution, '%') AS percent_contribution

FROM final_info;
