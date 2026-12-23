-- Day 14: Which Terminal?
-- Challenge: VisuaLeaf Advent of SQL 2026
-- Difficulty: Medium

-- Task Description:
-- Identify terminals used to record Nice List entries
-- between midnight and 04:59.
-- Return each terminal ID, its location and the number
-- of night-time entries.
-- Sort by entry count in descending order, then by
-- terminal ID in ascending order.

-- SQL Concepts: JOIN, TIME(), COUNT(), FILTER,
-- Multi-column GROUP BY, HAVING, ORDER BY

-- Solution:
SELECT t.id AS terminal,
       t.location,
       COUNT(*) FILTER (
           WHERE TIME(nll.logged_at) < '05:00:00'
       ) AS entries
FROM terminals AS t
JOIN nice_list_log AS nll
    ON nll.terminal = t.id
GROUP BY t.id, t.location
HAVING entries > 0
ORDER BY entries DESC, terminal ASC;

-- Result: 2 rows returned.
-- Status: Passed all 3 test cases.

-- Key Takeaway:
-- FILTER applies a condition to a specific aggregate
-- without removing records before grouping.
-- HAVING removes groups with zero night-time entries.
-- TIME() returns a zero-padded HH:MM:SS string in SQLite,
-- so consistent time formatting is important.
-- Grouping by multiple columns summarises activity
-- by terminal ID and location.
