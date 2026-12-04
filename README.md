# HCL Training – Module 4: SQL and Relational Databases

## Project Overview
This repository contains the complete set of practical SQL exercises for **HCL Training – Module 4: SQL and Relational Databases**. It demonstrates relational schema design with referential integrity, multi-table joins, aggregate reporting, and ACID-compliant transaction management using **SQLite 3**.

---

## Objective
- Design normalized relational database tables (`Student`, `Course`, and `Enrollment`) with `PRIMARY KEY`, `FOREIGN KEY`, `UNIQUE`, `NOT NULL`, and `CHECK` constraints.
- Populate tables with realistic sample data and verify referential integrity.
- Query related data across multiple tables using `INNER JOIN`.
- Summarize student performance per course using `GROUP BY` and `AVG()`.
- Demonstrate database atomicity and consistency with `BEGIN TRANSACTION`, `COMMIT`, and `ROLLBACK`.

---

## Technologies Used
- **SQL Dialect:** SQLite 3 (`3.42.0`)
- **CLI Tool:** `sqlite3`
- **Version Control:** Git & GitHub

---

## Project Structure

```text
HCL-test/
├── README.md
├── sql/
│   ├── 01_create_tables.sql
│   ├── 02_insert_sample_data.sql
│   ├── 03_inner_join.sql
│   ├── 04_group_by_average.sql
│   └── 05_commit_rollback.sql
└── outputs/
    └── execution_results.png
```

---

## Database Schema

### 1. `Student`
| Column | Data Type | Constraints | Description |
| :--- | :--- | :--- | :--- |
| `student_id` | `INTEGER` | `PRIMARY KEY` | Unique student identifier |
| `student_name` | `TEXT` | `NOT NULL` | Full name of the student |
| `mark` | `REAL` | `NOT NULL`, `CHECK (mark >= 0 AND mark <= 100)` | Student score (0–100) |

### 2. `Course`
| Column | Data Type | Constraints | Description |
| :--- | :--- | :--- | :--- |
| `course_id` | `INTEGER` | `PRIMARY KEY` | Unique course identifier |
| `course_code` | `TEXT` | `NOT NULL`, `UNIQUE` | Short course code (e.g., `SQL101`) |
| `course_name` | `TEXT` | `NOT NULL` | Full title of the course |
| `credits` | `INTEGER` | `NOT NULL`, `CHECK (credits > 0)` | Credit hours for the course |

### 3. `Enrollment`
| Column | Data Type | Constraints | Description |
| :--- | :--- | :--- | :--- |
| `enrollment_id` | `INTEGER` | `PRIMARY KEY` | Unique enrollment record ID |
| `student_id` | `INTEGER` | `NOT NULL`, `FOREIGN KEY` → `Student(student_id)` | Enrolled student ID |
| `course_id` | `INTEGER` | `NOT NULL`, `FOREIGN KEY` → `Course(course_id)` | Enrolled course ID |
| `enrolled_date` | `TEXT` | `NOT NULL`, `DEFAULT (DATE('now'))` | Enrollment date (`YYYY-MM-DD`) |

- Composite `UNIQUE (student_id, course_id)` prevents duplicate enrollments in the same course.
- `ON DELETE CASCADE` and `ON UPDATE CASCADE` maintain referential integrity automatically.

---

## Table Relationships

`Student` and `Course` share a **many-to-many (M:N)** relationship resolved through the `Enrollment` junction table:

```mermaid
erDiagram
    STUDENT {
        INTEGER student_id PK
        TEXT student_name
        REAL mark
    }
    COURSE {
        INTEGER course_id PK
        TEXT course_code UK
        TEXT course_name
        INTEGER credits
    }
    ENROLLMENT {
        INTEGER enrollment_id PK
        INTEGER student_id FK
        INTEGER course_id FK
        TEXT enrolled_date
    }

    STUDENT ||--o{ ENROLLMENT : "enrolls in"
    COURSE ||--o{ ENROLLMENT : "has"
```

---

## Practical Exercises

### Exercise 1: Create Tables with Constraints (`sql/01_create_tables.sql` & `sql/02_insert_sample_data.sql`)
- Creates `Student`, `Course`, and `Enrollment` tables with `PRAGMA foreign_keys = ON;`.
- Enforces entity integrity (`PRIMARY KEY`), referential integrity (`FOREIGN KEY`), and domain integrity (`CHECK`, `NOT NULL`, `UNIQUE`).
- Inserts 6 students, 4 courses, and 12 enrollment records.

### Exercise 2: INNER JOIN Query (`sql/03_inner_join.sql`)
- Joins `Enrollment`, `Student`, and `Course` to display `student_id`, `student_name`, `course_code`, `course_name`, `mark`, and `enrolled_date`, sorted by course name and student name.

### Exercise 3: GROUP BY and AVG() Aggregation (`sql/04_group_by_average.sql`)
- Groups enrollments by course and calculates `enrolled_students` (`COUNT`), `average_mark` (`ROUND(AVG(s.mark), 2)`), `lowest_mark` (`MIN`), and `highest_mark` (`MAX`), ordered by highest average mark first.

### Exercise 4: Transactions — COMMIT and ROLLBACK (`sql/05_commit_rollback.sql`)
- **COMMIT:** Starts a transaction, inserts a new student (`Karthik Nair`, mark `89.0`), updates `Rohan Verma`'s mark to `80.0`, and commits permanently.
- **ROLLBACK:** Starts a transaction, sets `Aarav Sharma`'s mark to `0.0` and deletes `Ananya Krishnan`, verifies the temporary uncommitted state, then issues `ROLLBACK` to restore the database to the last committed state.

---

## SQL Concepts Used
- **DDL (Data Definition Language):** `CREATE TABLE`, `DROP TABLE IF EXISTS`, `PRIMARY KEY`, `FOREIGN KEY`, `UNIQUE`, `CHECK`, `DEFAULT`, `ON DELETE CASCADE`, `ON UPDATE CASCADE`
- **DML (Data Manipulation Language):** `INSERT INTO`, `UPDATE`, `DELETE FROM`
- **DQL (Data Query Language):** `SELECT`, `INNER JOIN`, `ORDER BY`, `GROUP BY`
- **Aggregate & Scalar Functions:** `AVG()`, `COUNT()`, `MIN()`, `MAX()`, `ROUND()`
- **TCL (Transaction Control Language):** `BEGIN TRANSACTION`, `COMMIT`, `ROLLBACK`

---

## Instructions to Run the Project

Run the scripts sequentially against a test SQLite database:

```bash
sqlite3 -bail test_hcl.db ".read sql/01_create_tables.sql"
sqlite3 -bail test_hcl.db ".read sql/02_insert_sample_data.sql"
sqlite3 -bail -header -column test_hcl.db ".read sql/03_inner_join.sql"
sqlite3 -bail -header -column test_hcl.db ".read sql/04_group_by_average.sql"
sqlite3 -bail -header -column test_hcl.db ".read sql/05_commit_rollback.sql"
```

---

## Expected Outputs & Execution Results

### Expected Summary
1. **Tables & Constraints:** 3 tables created; invalid foreign keys or out-of-range marks (`< 0` or `> 100`) are rejected.
2. **INNER JOIN (`03_inner_join.sql`):** Returns 12 rows pairing each student with their enrolled courses.
3. **GROUP BY & AVG() (`04_group_by_average.sql`):**
   - `SQL101` (4 students): `90.13`
   - `CLD104` (2 students): `86.5`
   - `WEB103` (3 students): `82.67`
   - `DSA102` (3 students): `81.5`
4. **COMMIT & ROLLBACK (`05_commit_rollback.sql`):** Committed `INSERT`/`UPDATE` persists (7 students total); rolled-back `UPDATE`/`DELETE` is completely undone.

All scripts were executed and verified on **SQLite 3.42.0**. The captured compiler/CLI output is saved in [outputs/execution_results.png](outputs/execution_results.png):

![SQLite Execution Results](outputs/execution_results.png)

---

## Learning Outcomes
- Understanding how to model many-to-many relationships using a junction table and foreign key constraints.
- Writing multi-table `INNER JOIN` queries to combine normalized data.
- Aggregating and sorting grouped records with `GROUP BY`, `AVG()`, `COUNT()`, `MIN()`, and `MAX()`.
- Using `COMMIT` and `ROLLBACK` to guarantee atomic, consistent database updates.
