/*
===============================================================================
PROJECT: PRODUCT COST SEGMENTATION ANALYSIS
===============================================================================

Purpose:
    Segment products into cost-based categories and analyze
    the distribution of products across different cost ranges.

Cost Segments:
    - Below 100
    - 100 - 500
    - 501 - 1000
    - Above 1000
    - NULL costs

Key Metrics:
    - Product Cost
    - Cost Range
    - Total Products per Cost Segment

SQL Techniques:
    - Common Table Expressions (CTEs)
    - CASE Statements
    - Aggregate Functions (COUNT)
    - GROUP BY
    - ORDER BY
    - Conditional Segmentation

===============================================================================
*/


-- =============================================================================
-- STEP 1: CLASSIFY PRODUCTS INTO COST SEGMENTS
-- =============================================================================

-- Assign each product to a cost-based category using its unit cost.
-- Each product is classified into exactly one cost range.

WITH product_cost_segments AS
(
    SELECT
        product_key,
        product_name,
        cost,

        -- Classify products according to their cost.
        CASE
            WHEN cost IS NULL THEN 'Unknown'
            WHEN cost < 100 THEN 'Below 100'
            WHEN cost <= 500 THEN '100-500'
            WHEN cost <= 1000 THEN '501-1000'
            ELSE 'Above 1000'
        END AS cost_range

    FROM gold.products_dim
)


-- =============================================================================
-- STEP 2: CALCULATE PRODUCT DISTRIBUTION BY COST RANGE
-- =============================================================================

-- Count the number of products belonging to each cost segment.
-- This helps understand the distribution of products across
-- different price/cost categories.

SELECT
    cost_range,

    -- Calculate the total number of products in each cost segment.
    COUNT(product_key) AS total_products

FROM product_cost_segments

-- Group products according to their assigned cost range.
GROUP BY
    cost_range

-- Display the most populated cost segments first.
ORDER BY
    total_products DESC;
