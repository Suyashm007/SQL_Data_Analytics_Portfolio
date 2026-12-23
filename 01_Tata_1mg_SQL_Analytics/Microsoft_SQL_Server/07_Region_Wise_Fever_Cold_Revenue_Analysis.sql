-- Dialect: Microsoft SQL Server 2019+
-- Review execution compatibility for your installed database version.

/*
===============================================================================
REGION-WISE FEVER & COLD REVENUE PERFORMANCE ANALYSIS
===============================================================================

Project:
    Tata 1mg - SQL Business Analysis

Business Objective:
    Compare revenue generated from the Fever & Cold product category across
    different cities between September–October 2025 and September–October 2026.

Purpose:
    Evaluate Region-wise revenue performance and identify cities experiencing
    revenue growth or decline over the selected comparison periods.

Key Metrics:
    1. Revenue generated in September–October 2025.
    2. Revenue generated in September–October 2026.
    3. Revenue difference between the two periods.
    4. Revenue growth percentage (Year-over-Year).

Business Rules:
    - Include only products belonging to the 'Fever & Cold' category.
    - Include only fulfilled order items.
    - Consider only delivered orders.
    - Calculate revenue using quantity multiplied by unit price.
    - Compare identical two-month periods across both years.

===============================================================================
*/


-- ============================================================================
-- STEP 1: Region-WISE REVENUE CALCULATION
-- ============================================================================

WITH cte AS
(
    SELECT
        c.region,

        -- Calculate revenue for September–October 2025
        SUM(
            CASE
                WHEN o.order_datetime >= '2025-09-01'
                AND o.order_datetime < '2025-11-01'
                THEN oi.quantity * oi.unit_price
                ELSE 0
            END
        ) AS revenue_2025,

        -- Calculate revenue for September–October 2026
        SUM(
            CASE
                WHEN o.order_datetime >= '2026-09-01'
                AND o.order_datetime < '2026-11-01'
                THEN oi.quantity * oi.unit_price
                ELSE 0
            END
        ) AS revenue_2026


    FROM cities AS c

    -- Connect Regions with their respective customers
    LEFT JOIN customers AS cu
        ON c.city_id = cu.city_id

    -- Retrieve customer order information
    LEFT JOIN orders AS o
        ON cu.customer_id = o.customer_id

    -- Retrieve individual products purchased in each order
    LEFT JOIN order_items AS oi
        ON o.order_id = oi.order_id

    -- Retrieve product category information
    LEFT JOIN products AS p
        ON p.product_id = oi.product_id


    -- Apply business filters
    WHERE
        p.category = 'Fever & Cold'
        AND oi.item_status = 'Fulfilled'
        AND o.order_status = 'Delivered'


    -- Aggregate revenue at the Region level
    GROUP BY c.region
),
cte_2 AS

(
-- ============================================================================
-- STEP 2: REVENUE COMPARISON AND GROWTH ANALYSIS
-- ============================================================================

    SELECT
        region,

        -- Revenue generated during each comparison period
        revenue_2025,
        revenue_2026,

        -- Calculate percentage revenue growth or decline
        ROUND(
            (
                CAST((revenue_2026 - revenue_2025) AS DECIMAL(18,4))
                / NULLIF(revenue_2025, 0)
            ) * 100,
            2
        ) AS revenue_growth_percentage


    FROM cte
)    

SELECT 
    region,
    revenue_2025,
    revenue_2026,

    -- Calculate absolute revenue difference
    CASE
        WHEN revenue_2026 > revenue_2025 
        THEN CONCAT('+', (revenue_2026 - revenue_2025))
        
        WHEN revenue_2026 < revenue_2025 
        THEN CONCAT('-', (revenue_2026 - revenue_2025))
    END AS revenue_difference,

    -- Calculate percentage revenue growth or decline
    CASE
        WHEN revenue_2026 > revenue_2025 
        THEN CONCAT('+', ROUND((CAST((revenue_2026 - revenue_2025) AS DECIMAL(18,4)) / NULLIF(revenue_2025, 0)) * 100, 2), '%')

        WHEN revenue_2026 < revenue_2025 
        THEN CONCAT('-', ABS(ROUND((CAST((revenue_2026 - revenue_2025) AS DECIMAL(18,4)) / NULLIF(revenue_2025, 0)) * 100, 2)), '%')
        ELSE '0%'
    END AS revenue_growth_percentage

FROM cte_2

-- Rank regions according to their revenue growth percentage
ORDER BY revenue_growth_percentage DESC