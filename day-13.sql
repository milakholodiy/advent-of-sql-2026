-- Day 13: Chain of Command
-- Challenge: VisuaLeaf Advent of SQL 2026
-- Difficulty: Medium

-- Learning Status: Assisted solution - further practice required.
-- The challenge was accepted, but I am not yet confident
-- writing recursive CTEs independently.

-- Task Description:
-- Find every manager above Holly Frostwhistle in the
-- organisational hierarchy.
-- Return each manager's name and reporting level,
-- starting with her direct manager at level 1.

-- SQL Concepts: WITH RECURSIVE, UNION ALL, JOIN,
-- Hierarchical Data, Recursion

-- Solution:
WITH RECURSIVE up AS (
    SELECT manager_id AS id, 1 AS level
    FROM elves
    WHERE name = 'Holly Frostwhistle'
      AND manager_id IS NOT NULL

    UNION ALL

    SELECT e.manager_id, up.level + 1
    FROM up
    JOIN elves AS e ON e.id = up.id
    WHERE e.manager_id IS NOT NULL
)
SELECT e.name, up.level
FROM up
JOIN elves AS e ON e.id = up.id
ORDER BY up.level ASC;
