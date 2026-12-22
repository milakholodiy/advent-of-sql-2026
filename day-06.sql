-- Day 06: Changed Overnight
-- Challenge: VisuaLeaf Advent of SQL 2026
-- Difficulty: Medium

-- Task Description:
-- Count the children whose total score was zero or positive
-- at the end of November 16, but is now negative.
-- Treat missing entries before November 17 as a score of zero.
-- Return a single row with the column children.

-- SQL Concepts: COALESCE(), SUM(), FILTER, Subquery,
-- GROUP BY, WHERE, COUNT()

-- Solution:
SELECT COUNT(*) AS children
FROM (
    SELECT child_id,
           COALESCE(
               SUM(points) FILTER (WHERE logged_at < '2026-11-17'),
               0
           ) AS before,
           SUM(points) AS now
    FROM nice_list_log
    GROUP BY child_id
) AS scores
WHERE before >= 0 AND now < 0;

-- Result: 1 row returned (30 children).
-- Status: Passed all 3 test cases.

-- Key Takeaway:
-- FILTER applies a condition to a particular aggregate,
-- allowing historical and current scores to be calculated
-- side by side.
-- COALESCE replaces missing historical scores with zero.
-- A subquery produces one row per child, allowing the outer
-- query to filter and count children whose status changed.
