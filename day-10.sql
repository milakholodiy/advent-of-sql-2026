-- Day 10: Reindeer Games
-- Challenge: VisuaLeaf Advent of SQL 2026
-- Difficulty: Easy

-- Task Description:
-- Calculate the total distance flown by each reindeer
-- during November 2026.
-- Return the reindeer name and total kilometres.
-- Sort by distance in descending order, then by name
-- alphabetically.

-- SQL Concepts: JOIN, SUM(), Date Range Filtering,
-- GROUP BY, ORDER BY, Column Aliases

SELECT SUM(km) AS total_km, name
FROM flights AS f
JOIN reindeer AS r
    ON f.reindeer_id = r.id
WHERE f.flown_on >= '2026-11-01'
    AND f.flown_on < '2026-12-01'
GROUP BY r.name
ORDER BY total_km DESC, name;
