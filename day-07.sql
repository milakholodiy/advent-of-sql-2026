-- Day 07: The Night Shift
-- Challenge: VisuaLeaf Advent of SQL 2026
-- Difficulty: Medium

-- Task Description:
-- Identify entries recorded between midnight and 04:59.
-- Count the number of entries for each night.
-- Return the date and total entries in chronological order.

-- SQL Concepts: DATE(), TIME(), WHERE, COUNT(),
-- GROUP BY, ORDER BY

-- Solution:
SELECT DATE(logged_at) AS night,
       COUNT(*) AS entries
FROM nice_list_log
WHERE TIME(logged_at) < '05:00'
GROUP BY night
ORDER BY night ASC;

-- Result: 6 rows returned.
-- Status: Passed all 3 test cases.

-- Key Takeaway:
-- DATE() extracts the date from a timestamp.
-- TIME() extracts the time, allowing filtering by time of day.
-- GROUP BY and COUNT(*) calculate the number of entries
-- recorded during each night.
