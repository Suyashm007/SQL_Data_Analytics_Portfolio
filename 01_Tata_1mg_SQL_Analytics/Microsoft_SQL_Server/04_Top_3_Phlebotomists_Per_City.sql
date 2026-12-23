-- Dialect: Microsoft SQL Server 2019+
-- Review execution compatibility for your installed database version.

/*
===============================================================================
CITY-WISE TOP 3 PHLEBOTOMIST PERFORMANCE ANALYSIS
===============================================================================

Business Objective:
    Identify the top 3 phlebotomists in each city based on the number of
    successfully collected lab bookings.

Key Metrics:
    1. Total collected bookings.
    2. Total missed bookings.
    3. City-wise phlebotomist performance ranking.

Methodology:
    1. Join cities, phlebotomists, and lab_bookings tables.
    2. Calculate collected and missed bookings using conditional aggregation.
    3. Rank phlebotomists within each city using DENSE_RANK().
    4. Retrieve phlebotomists falling within the top 3 ranks.
    5. Display rankings in ordinal format (1st, 2nd, 3rd).

Ranking Logic:
    DENSE_RANK() ensures that phlebotomists with equal collected bookings
    receive the same rank.

    All phlebotomists within the top 3 ranks are included, even when ties
    result in more than three individual records per city.

===============================================================================
*/


-- ============================================================================
-- STEP 1: Calculate collection performance for each phlebotomist
-- ============================================================================

WITH cte_1 AS
(
    SELECT
        c.city_name,
        p.phlebotomist_name,

        -- Count successfully collected bookings
        SUM(CASE WHEN l.collection_status = 'Collected' THEN 1 ELSE 0 END) AS collected,

        -- Count missed bookings
        SUM(CASE WHEN l.collection_status = 'Missed' THEN 1 ELSE 0 END) AS missed

    FROM cities AS c

    LEFT JOIN phlebotomists AS p
        ON c.city_id = p.city_id

    LEFT JOIN lab_bookings AS l
        ON p.phlebotomist_id = l.phlebotomist_id

    GROUP BY
        c.city_name,
        p.phlebotomist_name
),


-- ============================================================================
-- STEP 2: Rank phlebotomists within each city
-- ============================================================================

cte_2 AS
(
    SELECT
        city_name,
        phlebotomist_name,
        collected,
        missed,

        DENSE_RANK() OVER (
            PARTITION BY city_name
            ORDER BY collected DESC
        ) AS collection_rank

    FROM cte_1
)


-- ============================================================================
-- STEP 3: Retrieve the top 3 ranked phlebotomists
-- ============================================================================

SELECT
    city_name,
    phlebotomist_name,
    collected,
    missed,

    -- Convert numerical rankings into ordinal format
    CASE
        WHEN collection_rank = 1 THEN '1st'
        WHEN collection_rank = 2 THEN '2nd'
        WHEN collection_rank = 3 THEN '3rd'
    END AS rank

FROM cte_2

WHERE collection_rank <= 3

ORDER BY
    city_name,
    collection_rank,
    phlebotomist_name;
