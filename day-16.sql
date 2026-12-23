-- Day 16: Who Was There?
-- Challenge: VisuaLeaf Advent of SQL 2026

-- Task Description:
-- Identify elves who entered the Logistics Bay between
-- midnight and 04:59 during November 2026.
-- Count the distinct nights on which each elf entered.
-- Return elf and nights, sorted by nights descending,
-- then by elf name alphabetically.

-- SQL Concepts: JOIN, COUNT(DISTINCT), DATE(), TIME(),
-- FILTER, GROUP BY, HAVING, ORDER BY

-- Solution:
SELECT e.name AS elf,
       COUNT(DISTINCT DATE(ds.swiped_at)) FILTER (
           WHERE TIME(ds.swiped_at) < '05:00:00'
             AND ds.direction = 'in'
             AND ds.door = 'Logistics Bay'
       ) AS nights
FROM door_swipes AS ds
JOIN elves AS e
    ON ds.elf_id = e.id
WHERE DATE(ds.swiped_at) BETWEEN '2026-11-01' AND '2026-11-30'
GROUP BY e.id, e.name
HAVING nights > 0
ORDER BY nights DESC, elf ASC;

-- Status: Accepted and solved.

-- Key Takeaway:
-- COUNT(DISTINCT DATE()) counts unique nights rather
-- than individual badge swipes.
-- FILTER applies conditions to a specific aggregate.
-- HAVING excludes elves with zero qualifying nights.

-- Learning Note:
-- I independently identified the JOIN, filtering and
-- grouping logic, and refined the aggregation to count
-- distinct dates instead of summing swipe IDs.
