-- ============================================================================
-- HCL Training - Module 4: SQL and Relational Databases
-- File: 01_create_tables.sql
-- Dialect: SQLite 3
-- Description: Creates Student, Course, and Enrollment tables with
--              PRIMARY KEY, FOREIGN KEY, UNIQUE, NOT NULL, and CHECK constraints.
-- ============================================================================

-- Enable foreign key constraint enforcement in SQLite
PRAGMA foreign_keys = ON;

-- Drop existing tables in reverse dependency order for clean re-execution
DROP TABLE IF EXISTS Enrollment;
DROP TABLE IF EXISTS Course;
DROP TABLE IF EXISTS Student;

-- 1. Student Table
CREATE TABLE Student (
    student_id   INTEGER PRIMARY KEY,
    student_name TEXT    NOT NULL,
    mark         REAL    NOT NULL CHECK (mark >= 0 AND mark <= 100)
);

-- 2. Course Table
CREATE TABLE Course (
    course_id   INTEGER PRIMARY KEY,
    course_code TEXT    NOT NULL UNIQUE,
    course_name TEXT    NOT NULL,
    credits     INTEGER NOT NULL CHECK (credits > 0)
);

-- 3. Enrollment Table (Junction table linking Student and Course)
CREATE TABLE Enrollment (
    enrollment_id INTEGER PRIMARY KEY,
    student_id    INTEGER NOT NULL,
    course_id     INTEGER NOT NULL,
    enrolled_date TEXT    NOT NULL DEFAULT (DATE('now')),
    CONSTRAINT fk_enrollment_student
        FOREIGN KEY (student_id) REFERENCES Student (student_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CONSTRAINT fk_enrollment_course
        FOREIGN KEY (course_id) REFERENCES Course (course_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CONSTRAINT uq_student_course
        UNIQUE (student_id, course_id)
);
