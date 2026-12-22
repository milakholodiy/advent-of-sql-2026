-- Day 02: Letters from Everywhere
-- Challenge: VisuaLeaf Advent of SQL 2026
-- Difficulty: Easy

-- Task Description:
-- Calculate how many children are recorded in each country.
-- Return the country and the number of children.
-- Sort by child count from highest to lowest, then by country
-- name alphabetically when counts are equal.

-- SQL Concepts: SELECT, COUNT(), GROUP BY, ORDER BY, AS

-- Solution:
SELECT country, COUNT(*) AS children
FROM children
GROUP BY country
ORDER BY children DESC, country ASC;

-- Result: 15 rows returned.
-- Status: Query executed successfully; answer check pending.

-- Key Takeaway:
-- GROUP BY groups rows by country, and COUNT(*) counts the
-- records in each group. ORDER BY supports multiple sorting
-- criteria, which helps break ties consistently.
