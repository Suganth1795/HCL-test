-- ============================================================================
-- HCL Training - Module 4: SQL and Relational Databases
-- File: 04_group_by_average.sql
-- Dialect: SQLite 3
-- Description: Exercise 3 - GROUP BY and AVG() to calculate average marks
--              per course, along with enrollment count, min, and max marks.
-- ============================================================================

PRAGMA foreign_keys = ON;

SELECT
    c.course_id,
    c.course_code,
    c.course_name,
    COUNT(s.student_id)      AS enrolled_students,
    ROUND(AVG(s.mark), 2)    AS average_mark,
    MIN(s.mark)              AS lowest_mark,
    MAX(s.mark)              AS highest_mark
FROM Course AS c
INNER JOIN Enrollment AS e
    ON c.course_id = e.course_id
INNER JOIN Student AS s
    ON e.student_id = s.student_id
GROUP BY
    c.course_id,
    c.course_code,
    c.course_name
ORDER BY
    average_mark DESC;
