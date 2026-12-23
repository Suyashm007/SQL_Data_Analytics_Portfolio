-- Dialect: Microsoft SQL Server 2019+
-- Review execution compatibility for your installed database version.

/*
===============================================================================
CATEGORY-WISE GENERIC SUBSTITUTION & CUSTOMER SAVINGS ANALYSIS
===============================================================================

Objective:
    Analyze category-wise substitution of branded products with cheaper
    generic alternatives and evaluate the resulting customer savings.

Key Metrics:
    1. Total quantity switched to cheaper generic products.
    2. Total quantity sold across each product category.
    3. Total estimated savings generated for customers.
    4. Generic substitution percentage by product category.

Business Rules:
    - Only products with a recorded original product substitution are considered.
    - A substitution is counted only when the generic product's selling price
      is lower than the original branded product's selling price.
    - Customer savings are calculated using the price difference multiplied
      by the quantity purchased.

===============================================================================
*/


-- ============================================================================
-- STEP 1: CALCULATE GENERIC SUBSTITUTIONS AND CUSTOMER SAVINGS
-- ============================================================================

WITH cte_1 AS
(
    SELECT
        gp.category,

        -- Total quantity of cheaper generic products purchased.
        SUM(oi.quantity) AS total_generic_quantity,

        -- Estimated customer savings from switching to cheaper alternatives.
        SUM((op.selling_price - gp.selling_price) * oi.quantity) AS total_savings

    FROM order_items AS oi

    -- Retrieve details of the actual purchased product (generic alternative).
    LEFT JOIN products AS gp 
        ON oi.product_id = gp.product_id

    -- Retrieve details of the original branded product.
    LEFT JOIN products AS op
        ON oi.substituted_from_product_id = op.product_id

    WHERE
        -- Include only order items with a recorded product substitution.
        oi.substituted_from_product_id IS NOT NULL

        -- Consider only substitutions where the alternative is cheaper.
        AND gp.selling_price < op.selling_price

    GROUP BY
        gp.category
),


-- ============================================================================
-- STEP 2: CALCULATE TOTAL QUANTITY SOLD IN EACH CATEGORY
-- ============================================================================

cte_2 AS
(
    SELECT
        p.category,

        -- Total quantity sold in the category, including substituted
        -- and non-substituted products.
        SUM(oi.quantity) AS total_category_quantity

    FROM order_items AS oi

    LEFT JOIN products AS p
        ON p.product_id = oi.product_id

    GROUP BY
        p.category
)


-- ============================================================================
-- STEP 3: COMBINE METRICS AND CALCULATE SUBSTITUTION PERCENTAGE
-- ============================================================================

SELECT
    cte_1.category,

    -- Total quantity sold across the category.
    cte_2.total_category_quantity,

    -- Total quantity switched to cheaper generic alternatives.
    cte_1.total_generic_quantity,

    -- Total estimated savings generated for customers.
    cte_1.total_savings,

    -- Percentage of category sales volume represented by cheaper
    -- generic substitutions.
    ROUND(
        (
            CAST(cte_1.total_generic_quantity AS DECIMAL(18,4))
                        / 
            NULLIF(cte_2.total_category_quantity, 0)
        ) * 100
      , 2) AS switching_percentage

FROM cte_1

-- Match substitution metrics with total category sales.
INNER JOIN cte_2
    ON cte_1.category = cte_2.category

-- Rank categories by generic substitution percentage.
ORDER BY switching_percentage DESC;


-- ============================================================================
-- END OF ANALYSIS
-- ============================================================================