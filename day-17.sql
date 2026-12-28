-- Day 17: Every Single Time
-- Challenge: VisuaLeaf Advent of SQL 2026
-- Difficulty: Hard

-- Task Description:
-- Identify elves who entered the Logistics Bay between
-- midnight and 04:59 on every night when the Nice List
-- was edited using terminal LOGI-07.
-- Return only the elf name, sorted alphabetically.

-- SQL Concepts: CTE, DISTINCT, DATE(), TIME(), JOIN,
-- COUNT(), GROUP BY, HAVING, Subquery, Relational Division

-- Solution:
WITH edit_nights AS (
    SELECT DISTINCT DATE(logged_at) AS night
    FROM nice_list_log
    WHERE terminal = 'LOGI-07'
      AND TIME(logged_at) < '05:00:00'
)
SELECT e.name AS elf
FROM door_swipes AS ds
JOIN elves AS e
    ON e.id = ds.elf_id
JOIN edit_nights AS en
    ON DATE(ds.swiped_at) = en.night
WHERE ds.direction = 'in'
    AND ds.door = 'Logistics Bay'
    AND TIME(ds.swiped_at) < '05:00:00'
GROUP BY e.id, e.name
HAVING COUNT(DISTINCT en.night) = (
    SELECT COUNT(*)
    FROM edit_nights
)
ORDER BY elf ASC;

-- Result: 2 rows returned.
-- Status: Passed all 3 test cases.

-- Key Takeaway:
-- Relational division identifies entities that satisfy
-- every required condition.
-- The CTE establishes the required dates, JOIN matches
-- relevant records, and HAVING compares the number of
-- qualifying dates with the total number of required dates.

-- Learning Note:
-- I independently identified the relevant tables and
-- filtering conditions but required guidance to implement
-- relational division.
-- Further practice: relational division and subqueries.
