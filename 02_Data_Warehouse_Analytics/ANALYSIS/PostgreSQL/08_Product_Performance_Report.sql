CREATE OR REPLACE VIEW gold.product_report AS
/*
===============================================================================
PRODUCT REPORT
===============================================================================

Purpose:
    Consolidate key product metrics and performance indicators.

Highlights:
    1. Retrieve basic product information:
       - Product name, category, subcategory, and cost.

    2. Segment products based on total revenue:
       - High-Performing
       - Mid-Performing
       - Low-Performing

    3. Calculate product-level metrics:
       - Total orders
       - Total sales
       - Total quantity sold
       - Total unique customers
       - Product lifespan (months)

    4. Calculate key performance indicators:
       - Average order value (AOV)
       - Average monthly revenue
       - Last order date

SQL Techniques:
    - LEFT JOIN
    - Aggregate Functions
    - COUNT(DISTINCT)
    - AGE() and EXTRACT()
    - CASE Statements
    - Numeric Calculations
    - TO_CHAR() Formatting

===============================================================================
*/


-- ============================================================================
-- 1. BASIC INFORMATION
-- ============================================================================
-- Retrieve sales transaction details along with their corresponding
-- product information.

WITH basic_info AS
(
    SELECT
        s.order_number,
        s.order_date,
        s.customer_key,
        s.sales_amount,
        s.quantity,

        p.product_key,
        p.product_name,
        p.category,
        p.subcategory,
        p.cost

    FROM gold.sales_fact AS s

    LEFT JOIN gold.products_dim AS p
        ON s.product_key = p.product_key

    WHERE s.order_date IS NOT NULL
),

-- ============================================================================
-- 2. PRODUCT-LEVEL AGGREGATION
-- ============================================================================
-- Aggregate transaction-level data to calculate product-level metrics.

product_agg AS
(
    SELECT
        product_key,
        product_name,
        category,
        subcategory,
        cost,

        -- Calculate product lifespan in months using its first and last order.
        (
            EXTRACT(YEAR FROM AGE(MAX(order_date), MIN(order_date))) * 12
            +
            EXTRACT(MONTH FROM AGE(MAX(order_date), MIN(order_date)))
        ) AS lifespan,

        MAX(order_date) AS last_order_date,

        -- Count distinct orders and customers.
        COUNT(DISTINCT order_number) AS total_orders,
        COUNT(DISTINCT customer_key) AS total_customers,

        -- Calculate total product sales and quantity sold.
        SUM(sales_amount) AS total_sales,
        SUM(quantity) AS total_quantity

    FROM basic_info

    GROUP BY
        product_key,
        product_name,
        category,
        subcategory,
        cost
),

-- ============================================================================
-- 3. KPI CALCULATIONS AND PRODUCT SEGMENTATION
-- ============================================================================
-- Calculate product performance categories and key financial metrics.

final_info AS
(
    SELECT
        product_key,
        product_name,
        category,
        subcategory,
        cost,

        lifespan,
        last_order_date,

        total_orders,
        total_customers,
        total_sales,
        total_quantity,

        -- Segment products based on total revenue.
        CASE
            WHEN total_sales > 50000 THEN 'High-Performing'
            WHEN total_sales >= 10000 THEN 'Mid-Performing'
            ELSE 'Low-Performing'
        END AS product_segment,

        -- Calculate average order value.
        CASE
            WHEN total_orders = 0 THEN 0
            ELSE ROUND(total_sales / total_orders, 2)
        END AS avg_order_value,

        -- Calculate average monthly revenue.
        CASE
            WHEN lifespan = 0 THEN 0
            ELSE ROUND(total_sales / lifespan, 2)
        END AS avg_monthly_revenue

    FROM product_agg
),

-- ============================================================================
-- 4. FINAL FORMATTING
-- ============================================================================
-- Format numerical values for a clean and readable report.

final_formatted AS
(
    SELECT
        product_key,
        product_name,
        category,
        subcategory,

        TO_CHAR(cost, 'FM$999,999,999') AS cost,

        last_order_date,
        CONCAT(lifespan, ' months') AS lifespan,

        total_orders,
        total_customers,

        TO_CHAR(total_sales, 'FM$999,999,999') AS total_sales,
        TO_CHAR(total_quantity, 'FM999,999') AS total_quantity,

        product_segment,

        TO_CHAR(avg_order_value, 'FM$999,999,999.99') AS avg_order_value,
        TO_CHAR(avg_monthly_revenue, 'FM$999,999,999.99') AS avg_monthly_revenue

    FROM final_info
)

-- ============================================================================
-- 5. FINAL OUTPUT
-- ============================================================================
-- Return the consolidated product performance report.

SELECT
    product_key,
    product_name,
    category,
    subcategory,
    cost,
    last_order_date,
    lifespan,
    total_orders,
    total_customers,
    total_sales,
    total_quantity,
    product_segment,
    avg_order_value,
    avg_monthly_revenue

FROM final_formatted;
