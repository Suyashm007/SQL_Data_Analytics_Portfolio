-- Dialect: Microsoft SQL Server 2019+
-- Review execution compatibility for your installed database version.

/*
===============================================================================
WEEKLY FEVER PANEL BOOKING GROWTH ANALYSIS
===============================================================================

Business Objective:
    Analyse weekly Fever Panel test bookings across different cities
    starting August 2026.

Key Metrics:
    1. Weekly Fever Panel bookings per city.
    2. Previous week's bookings.
    3. Week-over-week growth percentage.
    4. Flag weeks with growth exceeding 50%.

Business Rules:
    1. Only Collected bookings are considered.
    2. Only Fever Panel tests are included.
    3. Analysis period: August 2026 onwards.
    4. Minimum 15 bookings required in both weeks for comparison.
    5. Flag weeks with more than 50% growth.

===============================================================================
*/


-- ============================================================================
-- STEP 1: CALCULATE WEEKLY BOOKINGS PER CITY
-- ============================================================================

WITH cte_1 AS
(
    SELECT
        c.city_name,

        DATEADD(day, -(DATEDIFF(day, '19000101', CAST(lb.booking_datetime AS date)) % 7), CAST(lb.booking_datetime AS date)) AS week_start,

        COUNT(*) AS current_week_booking

    FROM cities AS c

    LEFT JOIN phlebotomists AS p
        ON c.city_id = p.city_id

    LEFT JOIN lab_bookings AS lb
        ON p.phlebotomist_id = lb.phlebotomist_id

    LEFT JOIN lab_tests AS l
        ON lb.test_id = l.test_id

    WHERE
        lb.collection_status = 'Collected'
        AND l.test_category = 'Fever Panel'
        AND lb.booking_datetime >= '2026-08-01'
        AND lb.booking_datetime < '2027-01-01'

    GROUP BY
        c.city_name,
        DATEADD(day, -(DATEDIFF(day, '19000101', CAST(lb.booking_datetime AS date)) % 7), CAST(lb.booking_datetime AS date))
),


-- ============================================================================
-- STEP 2: RETRIEVE PREVIOUS WEEK'S BOOKINGS AND ASSIGN WEEK NUMBERS
-- ============================================================================

cte_2 AS
(
    SELECT
        city_name,
        week_start,
        current_week_booking,

        LAG(current_week_booking) OVER
        (
            PARTITION BY city_name
            ORDER BY week_start
        ) AS previous_week_booking,

        DENSE_RANK() OVER
        (
            ORDER BY week_start
        ) AS week_number

    FROM cte_1
),


-- ============================================================================
-- STEP 3: CALCULATE WEEK-OVER-WEEK GROWTH
-- ============================================================================

final_cte AS
(
    SELECT
        city_name,
        week_start,
        week_number,
        current_week_booking,
        previous_week_booking,

        ROUND(
            (
                CAST((current_week_booking - previous_week_booking) AS DECIMAL(18,4))
                / NULLIF(previous_week_booking, 0)
            ) * 100,
            2
        ) AS growth_percentage

    FROM cte_2
)


-- ============================================================================
-- FINAL OUTPUT: IDENTIFY WEEKS WITH MORE THAN 50% GROWTH
-- ============================================================================

SELECT
    city_name,
    week_start,

    CONCAT('Week ', week_number) AS week_number,

    current_week_booking,
    previous_week_booking,

    CASE
        WHEN growth_percentage IS NULL THEN NULL
        ELSE CONCAT(growth_percentage, '%')
    END AS growth_percentage,

    CASE
        WHEN growth_percentage > 50 THEN 'Growth Alert'
        ELSE 'Normal'
    END AS growth_flag

FROM final_cte

WHERE current_week_booking > 15

ORDER BY
    city_name,
    week_start;
