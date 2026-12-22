-- Day 03: Most Wanted
-- Challenge: VisuaLeaf Advent of SQL 2026
-- Difficulty: Easy

-- Task Description:
-- Identify the three most popular toys based on how many
-- children's wish lists include each toy.
-- Sort by total wishes in descending order, then by
-- toy name alphabetically to break ties.

-- SQL Concepts: JOIN, COUNT(), GROUP BY, ORDER BY, LIMIT

-- Solution:
SELECT t.name AS toy, COUNT(*) AS wishes
FROM wishes AS w
JOIN toys AS t
    ON w.toy_id = t.id
GROUP BY t.name
ORDER BY wishes DESC, toy ASC
LIMIT 3;

-- Result: 3 rows returned.
-- Status: Passed all 3 test cases.

-- Key Takeaway:
-- JOIN combines related tables, COUNT(*) counts records
-- within each group, and LIMIT returns only the top results.
