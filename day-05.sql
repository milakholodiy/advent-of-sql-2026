-- Day 05: Checking It Twice
-- Challenge: VisuaLeaf Advent of SQL 2026
-- Difficulty: Easy

-- Task Description:
-- Calculate each child's total score from their recorded deeds.
-- Classify children as nice if their score is zero or above,
-- or naughty if their score is negative.
-- Count the children in each category and sort by status.

-- SQL Concepts: CTE, CASE WHEN, SUM(), COUNT(), GROUP BY

-- Solution:
WITH scores AS (
    SELECT child_id, SUM(points) AS score
    FROM nice_list_log
    GROUP BY child_id
)
SELECT CASE
           WHEN score >= 0 THEN 'nice'
           ELSE 'naughty'
       END AS status,
       COUNT(*) AS children
FROM scores
GROUP BY status
ORDER BY status;

-- Result: 2 rows returned.
-- Status: Passed all 3 test cases.

-- Key Takeaway:
-- CTEs break complex queries into manageable steps.
-- CASE WHEN classifies records based on conditions.
-- GROUP BY and COUNT(*) summarise each classification.
