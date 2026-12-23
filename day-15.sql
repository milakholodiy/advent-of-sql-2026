-- Day 15: Cookie Fuel
-- Challenge: VisuaLeaf Advent of SQL 2026
-- Difficulty: Medium

-- Task Description:
-- Calculate the total number of cookies baked each day
-- and a 3-day moving average using the current day
-- and the previous two days.
-- Return day, cookies and avg_3d for November 24-30,
-- 2026, in chronological order.

-- SQL Concepts: CTE, DATE(), SUM(), AVG(),
-- Window Functions, ROWS BETWEEN, GROUP BY

-- Solution:
WITH daily AS (
    SELECT DATE(baked_at) AS day,
           SUM(cookies) AS cookies,
           AVG(SUM(cookies)) OVER (
               ORDER BY DATE(baked_at)
               ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
           ) AS avg_3d
    FROM cookie_batches
    GROUP BY day
)
SELECT day, cookies, avg_3d
FROM daily
WHERE day BETWEEN '2026-11-24' AND '2026-11-30'
ORDER BY day ASC;

-- Result: 7 rows returned.
-- Status: Passed all 3 test cases.

-- Key Takeaway:
-- GROUP BY and SUM() calculate daily cookie totals.
-- Window functions perform calculations across related
-- rows without collapsing them into a single row.
-- ROWS BETWEEN defines the moving average window.
-- Filtering dates after calculating the moving average
-- preserves the historical data needed for accurate results.

-- Learning Note:
-- I independently identified how to aggregate daily
-- totals and used guidance to apply the window function.
-- Further practice: OVER(), PARTITION BY, window frames,
-- moving averages and running totals.
