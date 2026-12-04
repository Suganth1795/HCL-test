-- ============================================================================
-- HCL Training - Module 4: SQL and Relational Databases
-- File: 05_commit_rollback.sql
-- Dialect: SQLite 3
-- Description: Exercise 4 - Demonstrates COMMIT and ROLLBACK using
--              explicit SQL transactions.
-- ============================================================================

PRAGMA foreign_keys = ON;

-- 1. Check initial state before transactions
SELECT '--- Initial Student Records ---' AS step;
SELECT student_id, student_name, mark FROM Student ORDER BY student_id;

-- 2. Demonstrate COMMIT (permanent change)
BEGIN TRANSACTION;

INSERT INTO Student (student_id, student_name, mark)
VALUES (7, 'Karthik Nair', 89.0);

UPDATE Student
SET mark = 80.0
WHERE student_id = 3;

COMMIT;

SELECT '--- After COMMIT (Karthik added, Rohan updated to 80.0) ---' AS step;
SELECT student_id, student_name, mark FROM Student ORDER BY student_id;

-- 3. Demonstrate ROLLBACK (reverted change)
BEGIN TRANSACTION;

UPDATE Student
SET mark = 0.0
WHERE student_id = 1;

DELETE FROM Student
WHERE student_id = 6;

SELECT '--- Inside Uncommitted Transaction (temporary changes) ---' AS step;
SELECT student_id, student_name, mark FROM Student ORDER BY student_id;

ROLLBACK;

SELECT '--- After ROLLBACK (changes reverted to committed state) ---' AS step;
SELECT student_id, student_name, mark FROM Student ORDER BY student_id;
