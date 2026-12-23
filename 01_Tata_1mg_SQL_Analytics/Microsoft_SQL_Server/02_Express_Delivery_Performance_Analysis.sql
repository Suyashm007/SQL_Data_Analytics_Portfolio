-- Dialect: Microsoft SQL Server 2019+
-- Review execution compatibility for your installed database version.

/*
===============================================================================
STATE AND CITY-WISE EXPRESS DELIVERY PERFORMANCE ANALYSIS
===============================================================================

Purpose:
    Evaluate Express delivery performance across different cities
    and their respective states.

Key Metrics:
    1. Number of Express orders delivered within 60 minutes.
    2. Number of Express orders delivered after 60 minutes.
    3. Percentage of delayed orders out of total Express orders.

Business Use:
    Identify cities with a higher number and proportion of delayed
    express orders to highlight potential delivery inefficiencies
    across different states.

===============================================================================
*/


-- ============================================================================
-- STEP 1: Calculate delivery time for each Express order
-- ============================================================================

WITH basic_info AS
(
    SELECT
        c.state,
        c.city_name,

        -- Calculate delivery time in minutes
        (
            EXTRACT(HOUR FROM AGE(o.delivered_datetime, o.order_datetime)) * 60
            +
            EXTRACT(MINUTE FROM AGE(o.delivered_datetime, o.order_datetime))
        ) AS delivery_time

    FROM orders AS o

    LEFT JOIN customers AS cu
        ON o.customer_id = cu.customer_id

    LEFT JOIN cities AS c
        ON c.city_id = cu.city_id

    WHERE
        o.delivery_type = 'Express'

        -- Exclude orders with missing timestamps
        AND o.order_datetime IS NOT NULL
        AND o.delivered_datetime IS NOT NULL
),


-- ============================================================================
-- STEP 2: Categorize and count orders based on delivery time for each city
-- ============================================================================

cte_2 AS
(
    SELECT
        state,
        city_name,

        -- Count orders delivered within 60 minutes
        COUNT(
            CASE
                WHEN delivery_time <= 60 THEN 1
            END
        ) AS orders_within_60_min,

        -- Count orders delivered after 60 minutes
        COUNT(
            CASE
                WHEN delivery_time > 60 THEN 1
            END
        ) AS orders_after_60_min

    FROM basic_info

    -- Group results by state and city
    GROUP BY
        state,
        city_name
)


-- ============================================================================
-- STEP 3: Calculate the percentage of delayed orders for each city
-- ============================================================================

SELECT
    state,
    city_name,

    orders_within_60_min,
    orders_after_60_min,

    -- Calculate delayed orders as a percentage of total Express orders
    CONCAT(
        ROUND(
            (
                CAST(orders_after_60_min AS DECIMAL(18,4))
                /
                NULLIF((orders_within_60_min + orders_after_60_min), 0)
            ) * 100,
            2
        ),
        '%'
    ) AS delayed_orders_percentage

FROM cte_2

-- Display cities with the highest number of delayed orders first
ORDER BY orders_after_60_min DESC;
