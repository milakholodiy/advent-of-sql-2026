-- Day 12: Quality Control
-- Challenge: VisuaLeaf Advent of SQL 2026
-- Difficulty: Medium

-- Task Description:
-- Find the three elves with the highest quality-control
-- failure rates among elves with at least 20 builds.
-- Return the elf name, total builds and failed builds.
-- Sort by failure rate descending, breaking ties by name.

-- SQL Concepts: JOIN, COUNT(), Conditional SUM(),
-- GROUP BY, HAVING, Ratio Ordering, Decimal Division, LIMIT

-- Solution:
SELECT e.name AS elf,
       COUNT(*) AS builds,
       SUM(b.passed_qc = 0) AS failed
FROM builds AS b
JOIN elves AS e
    ON b.elf_id = e.id
GROUP BY b.elf_id, e.name
HAVING COUNT(*) >= 20
ORDER BY 1.0 * failed / builds DESC, elf ASC
LIMIT 3;

-- Result: 3 rows returned.
-- Status: Accepted.

-- Key Takeaway:
-- In SQLite, a boolean comparison returns 1 for true
-- and 0 for false for non-NULL values.
-- SUM() counts the failed builds.
-- HAVING filters aggregated results.
-- Multiplying by 1.0 ensures decimal division
-- when calculating failure rates.
