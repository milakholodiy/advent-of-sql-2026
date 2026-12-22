-- Day 01: Report for Duty
-- Challenge: VisuaLeaf Advent of SQL 2026
-- Difficulty: Easy
-- Task Description:
-- Retrieve the names of all elves working in the Wrapping
-- department and display them in alphabetical order.
-- Return only the name column.

-- Solution:
SELECT name
FROM elves
WHERE department = 'Wrapping'
ORDER BY name ASC;

-- Result: 8 rows returned.
-- Status: Passed all 3 test cases.

-- Key Takeaway:
-- WHERE filters records based on a condition, while
-- ORDER BY sorts the results in ascending order.
