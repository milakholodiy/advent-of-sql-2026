-- Day 11: Grounded 
-- Challenge: VisuaLeaf Advent of SQL 2026 
-- Difficulty: Easy

-- Task Description:
-- Identify all reindeer whose most recent flight occurred
-- before November 26, 2026.
-- Return the reindeer name and the date of its last flight,
-- sorted alphabetically by name.

-- SQL Concepts: JOIN, MAX(), GROUP BY, HAVING, ORDER BY

-- Solution:
SELECT r.name AS reindeer,
       MAX(f.flown_on) AS last_flight
FROM flights AS f
JOIN reindeer AS r
    ON f.reindeer_id = r.id
GROUP BY r.name
HAVING MAX(f.flown_on) < '2026-11-26'
ORDER BY reindeer ASC;

-- Result: 1 row returned.
-- Status: Passed all 3 test cases.

-- Key Takeaway:
-- MAX() identifies the most recent flight date per reindeer.
-- HAVING filters grouped results based on aggregate values,
-- whereas WHERE filters individual rows before aggregation.
