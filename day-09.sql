-- Day 09: Wish You Were Here
-- Challenge: VisuaLeaf Advent of SQL 2026
-- Difficulty: Medium

-- Task Description:
-- Identify Nice List entries recorded using the badges
-- of elves who were on leave on the recording date.
-- Count the entries associated with each elf.
-- Sort by entry count in descending order, then by elf name
-- alphabetically.

-- SQL Concepts: Multiple JOINs, Range JOIN, BETWEEN,
-- DATE(), COUNT(), GROUP BY, ORDER BY

-- Solution:
SELECT e.name AS elf,
       COUNT(*) AS entries
FROM nice_list_log AS nll
JOIN elf_leave AS el
    ON el.elf_id = nll.recorded_by
    AND DATE(nll.logged_at) BETWEEN el.from_date AND el.to_date
JOIN elves AS e
    ON e.id = nll.recorded_by
GROUP BY e.name
ORDER BY entries DESC, elf ASC;

-- Result: 3 rows returned.
-- Status: Passed all 3 test cases.

-- Key Takeaway:
-- A range JOIN matches records using a range of values.
-- BETWEEN checks whether a date falls within a specified
-- period, including both the start and end dates.
-- Multiple JOINs combine activity logs, leave records
-- and employee information.
