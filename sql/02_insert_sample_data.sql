-- ============================================================================
-- HCL Training - Module 4: SQL and Relational Databases
-- File: 02_insert_sample_data.sql
-- Dialect: SQLite 3
-- Description: Inserts sample records into Student, Course, and Enrollment.
-- ============================================================================

PRAGMA foreign_keys = ON;

-- Clear existing data in reverse dependency order if re-running
DELETE FROM Enrollment;
DELETE FROM Course;
DELETE FROM Student;

-- Insert sample students
INSERT INTO Student (student_id, student_name, mark) VALUES
    (1, 'Aarav Sharma',    92.0),
    (2, 'Priya Patel',     85.5),
    (3, 'Rohan Verma',     78.0),
    (4, 'Sneha Iyer',      88.0),
    (5, 'Vikram Reddy',    95.0),
    (6, 'Ananya Krishnan', 74.5);

-- Insert sample courses
INSERT INTO Course (course_id, course_code, course_name, credits) VALUES
    (101, 'SQL101', 'Relational Databases & SQL',    4),
    (102, 'DSA102', 'Data Structures & Algorithms',  4),
    (103, 'WEB103', 'Web Application Development',   3),
    (104, 'CLD104', 'Cloud Computing Fundamentals',  3);

-- Insert sample enrollments (many-to-many relationship)
INSERT INTO Enrollment (enrollment_id, student_id, course_id, enrolled_date) VALUES
    (1,  1, 101, '2026-01-10'),
    (2,  1, 102, '2026-01-10'),
    (3,  2, 101, '2026-01-11'),
    (4,  2, 103, '2026-01-11'),
    (5,  3, 102, '2026-01-12'),
    (6,  3, 104, '2026-01-12'),
    (7,  4, 101, '2026-01-13'),
    (8,  4, 103, '2026-01-13'),
    (9,  5, 101, '2026-01-14'),
    (10, 5, 104, '2026-01-14'),
    (11, 6, 102, '2026-01-15'),
    (12, 6, 103, '2026-01-15');
