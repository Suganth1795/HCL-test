# Execution Results — HCL Training Module 4: SQL and Relational Databases

- **SQL Engine / Dialect:** SQLite 3 (`3.42.0`)
- **Test Database:** Isolated temporary test database (`hcl_test.db`)
- **Execution Status:** All 5 SQL scripts executed cleanly with exit code `0` and all constraints verified.

---

## 1. Table Creation & Schema Verification (`sql/01_create_tables.sql`)

**Command:**
```powershell
sqlite3 -bail hcl_test.db ".read sql/01_create_tables.sql"
sqlite3 hcl_test.db ".schema"
```

**Observed Schema:**
```sql
CREATE TABLE Student (
    student_id   INTEGER PRIMARY KEY,
    student_name TEXT    NOT NULL,
    mark         REAL    NOT NULL CHECK (mark >= 0 AND mark <= 100)
);
CREATE TABLE Course (
    course_id   INTEGER PRIMARY KEY,
    course_code TEXT    NOT NULL UNIQUE,
    course_name TEXT    NOT NULL,
    credits     INTEGER NOT NULL CHECK (credits > 0)
);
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
```

### Constraint Verification Tests
- Inserting an `Enrollment` with non-existent `student_id = 999`:
  - `Error: stepping, FOREIGN KEY constraint failed (19)` (Passed)
- Inserting a `Student` with out-of-range `mark = 150`:
  - `Error: stepping, CHECK constraint failed: mark >= 0 AND mark <= 100 (19)` (Passed)

---

## 2. Sample Data Verification (`sql/02_insert_sample_data.sql`)

**Command:**
```powershell
sqlite3 -bail hcl_test.db ".read sql/02_insert_sample_data.sql"
```

### `Student` Table (6 rows)
```text
student_id  student_name     mark
----------  ---------------  ----
1           Aarav Sharma     92.0
2           Priya Patel      85.5
3           Rohan Verma      78.0
4           Sneha Iyer       88.0
5           Vikram Reddy     95.0
6           Ananya Krishnan  74.5
```

### `Course` Table (4 rows)
```text
course_id  course_code  course_name                   credits
---------  -----------  ----------------------------  -------
101        SQL101       Relational Databases & SQL    4
102        DSA102       Data Structures & Algorithms  4
103        WEB103       Web Application Development   3
104        CLD104       Cloud Computing Fundamentals  3
```

### `Enrollment` Table (12 rows)
```text
enrollment_id  student_id  course_id  enrolled_date
-------------  ----------  ---------  -------------
1              1           101        2026-01-10
2              1           102        2026-01-10
3              2           101        2026-01-11
4              2           103        2026-01-11
5              3           102        2026-01-12
6              3           104        2026-01-12
7              4           101        2026-01-13
8              4           103        2026-01-13
9              5           101        2026-01-14
10             5           104        2026-01-14
11             6           102        2026-01-15
12             6           103        2026-01-15
```

---

## 3. INNER JOIN Query (`sql/03_inner_join.sql`)

**Command:**
```powershell
sqlite3 -bail -header -column hcl_test.db ".read sql/03_inner_join.sql"
```

**Output:**
```text
student_id  student_name     course_code  course_name                   mark  enrolled_date
----------  ---------------  -----------  ----------------------------  ----  -------------
3           Rohan Verma      CLD104       Cloud Computing Fundamentals  78.0  2026-01-12
5           Vikram Reddy     CLD104       Cloud Computing Fundamentals  95.0  2026-01-14
1           Aarav Sharma     DSA102       Data Structures & Algorithms  92.0  2026-01-10
6           Ananya Krishnan  DSA102       Data Structures & Algorithms  74.5  2026-01-15
3           Rohan Verma      DSA102       Data Structures & Algorithms  78.0  2026-01-12
1           Aarav Sharma     SQL101       Relational Databases & SQL    92.0  2026-01-10
2           Priya Patel      SQL101       Relational Databases & SQL    85.5  2026-01-11
4           Sneha Iyer       SQL101       Relational Databases & SQL    88.0  2026-01-13
5           Vikram Reddy     SQL101       Relational Databases & SQL    95.0  2026-01-14
6           Ananya Krishnan  WEB103       Web Application Development   74.5  2026-01-15
2           Priya Patel      WEB103       Web Application Development   85.5  2026-01-11
4           Sneha Iyer       WEB103       Web Application Development   88.0  2026-01-13
```

---

## 4. GROUP BY & AVG() Aggregation (`sql/04_group_by_average.sql`)

**Command:**
```powershell
sqlite3 -bail -header -column hcl_test.db ".read sql/04_group_by_average.sql"
```

**Output:**
```text
course_id  course_code  course_name                   enrolled_students  average_mark  lowest_mark  highest_mark
---------  -----------  ----------------------------  -----------------  ------------  -----------  ------------
101        SQL101       Relational Databases & SQL    4                  90.13         85.5         95.0
104        CLD104       Cloud Computing Fundamentals  2                  86.5          78.0         95.0
103        WEB103       Web Application Development   3                  82.67         74.5         88.0
102        DSA102       Data Structures & Algorithms  3                  81.5          74.5         92.0
```

---

## 5. Transaction Management: COMMIT & ROLLBACK (`sql/05_commit_rollback.sql`)

**Command:**
```powershell
sqlite3 -bail -header -column hcl_test.db ".read sql/05_commit_rollback.sql"
```

**Output:**
```text
step
-------------------------------
--- Initial Student Records ---
student_id  student_name     mark
----------  ---------------  ----
1           Aarav Sharma     92.0
2           Priya Patel      85.5
3           Rohan Verma      78.0
4           Sneha Iyer       88.0
5           Vikram Reddy     95.0
6           Ananya Krishnan  74.5

step
-----------------------------------------------------------
--- After COMMIT (Karthik added, Rohan updated to 80.0) ---
student_id  student_name     mark
----------  ---------------  ----
1           Aarav Sharma     92.0
2           Priya Patel      85.5
3           Rohan Verma      80.0
4           Sneha Iyer       88.0
5           Vikram Reddy     95.0
6           Ananya Krishnan  74.5
7           Karthik Nair     89.0

step
----------------------------------------------------------
--- Inside Uncommitted Transaction (temporary changes) ---
student_id  student_name  mark
----------  ------------  ----
1           Aarav Sharma  0.0
2           Priya Patel   85.5
3           Rohan Verma   80.0
4           Sneha Iyer    88.0
5           Vikram Reddy  95.0
7           Karthik Nair  89.0

step
------------------------------------------------------------
--- After ROLLBACK (changes reverted to committed state) ---
student_id  student_name     mark
----------  ---------------  ----
1           Aarav Sharma     92.0
2           Priya Patel      85.5
3           Rohan Verma      80.0
4           Sneha Iyer       88.0
5           Vikram Reddy     95.0
6           Ananya Krishnan  74.5
7           Karthik Nair     89.0
```
