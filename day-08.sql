-- Day 08: Whose Badge?
-- Challenge: VisuaLeaf Advent of SQL 2026
-- Difficulty: Medium

-- Task Description:
-- Identify which elves' badges were used to record entries
-- between midnight and 04:59.
-- Count the night-time entries associated with each elf.
-- Sort by entry count in descending order, then by elf name
-- alphabetically.

-- SQL Concepts: INNER JOIN, TIME(), WHERE, COUNT(),
-- GROUP BY, ORDER BY

-- Solution:
SELECT e.name AS elf,
       COUNT(*) AS entries
FROM nice_list_log AS l
JOIN elves AS e
    ON e.id = l.recorded_by
WHERE TIME(l.logged_at) < '05:00'
GROUP BY e.name
ORDER BY entries DESC, elf ASC;

-- Result: 4 rows returned.
-- Status: Passed all 3 test cases.

-- Key Takeaway:
-- JOIN links recorded badge IDs to the elves' names.
-- TIME() filters entries based on the time of day.
-- GROUP BY and COUNT(*) summarise night-time activity
-- associated with each elf's badge.
