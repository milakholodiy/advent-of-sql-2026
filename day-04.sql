-- Day 04: Workshop Hours
-- Challenge: VisuaLeaf Advent of SQL 2026
-- Difficulty: Easy

-- Task Description:
-- Calculate the total production time in hours for all
-- requested toys within each toy category.
-- Sort by total hours in descending order, then by
-- category name alphabetically.

-- SQL Concepts: JOIN, SUM(), GROUP BY, Decimal Division

-- Solution:
SELECT t.category,
       SUM(t.build_minutes) / 60.0 AS hours
FROM toys AS t
JOIN wishes AS w
    ON w.toy_id = t.id
GROUP BY t.category
ORDER BY hours DESC, t.category ASC;

-- Result: 7 rows returned.
-- Status: Passed all 3 test cases.

-- Key Takeaway:
-- JOIN accounts for every requested toy, while SUM()
-- calculates total production time within each category.
-- Dividing by 60.0 preserves decimal precision.
