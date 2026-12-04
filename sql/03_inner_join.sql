-- ============================================================================
-- HCL Training - Module 4: SQL and Relational Databases
-- File: 03_inner_join.sql
-- Dialect: SQLite 3
-- Description: Exercise 2 - INNER JOIN query to display student names
--              alongside their enrolled course names and marks.
-- ============================================================================

PRAGMA foreign_keys = ON;

SELECT
    s.student_id,
    s.student_name,
    c.course_code,
    c.course_name,
    s.mark,
    e.enrolled_date
FROM Enrollment AS e
INNER JOIN Student AS s
    ON e.student_id = s.student_id
INNER JOIN Course AS c
    ON e.course_id = c.course_id
ORDER BY
    c.course_name ASC,
    s.student_name ASC;
