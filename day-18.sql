-- Day 18: Caught in the Act
-- Challenge: VisuaLeaf Advent of SQL 2026

-- Task Description:
-- Identify which elves were inside the Logistics Bay
-- at the exact moment each fake Nice List entry was made.
-- Count the entries for which each elf was present.
-- Sort by entries descending, then by elf name.

-- SQL Concepts: CTE, CROSS JOIN, Correlated Subquery,
-- ORDER BY, LIMIT, COUNT(), GROUP BY

WITH fake_entries AS (
    SELECT logged_at
    FROM nice_list_log
    WHERE terminal = 'LOGI-07'
        AND TIME(logged_at) < '05:00:00'
)
SELECT e.name AS elf,
       COUNT(*) AS entries
FROM fake_entries AS fe
CROSS JOIN elves AS e
JOIN door_swipes AS ds
    ON ds.id = (
        SELECT s.id
        FROM door_swipes AS s
        WHERE s.elf_id = e.id
            AND s.swiped_at <= fe.logged_at
        ORDER BY s.swiped_at DESC, s.id DESC
        LIMIT 1
    )
WHERE ds.direction = 'in'
    AND ds.door = 'Logistics Bay'
GROUP BY e.id, e.name
ORDER BY entries DESC, elf ASC;

-- Status: Accepted and solved.

-- Key Takeaway:
-- The latest swipe before or at each fake entry determines
-- whether an elf was inside the Logistics Bay.
-- Unlike Day 17, this task requires exact timestamps
-- rather than matching dates.

-- Learning Note:
-- I initially tried to adapt my Day 17 solution
-- and considered using MIN() to establish a time.
-- I completed this challenge with guidance and need
-- further practice with correlated subqueries,
-- CROSS JOIN and timestamp-based event analysis.
