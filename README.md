# Student Performance & Attendance Tracker

A MySQL database for managing students, faculty, courses, attendance and marks, with reporting queries.

## How to Run

Requires MySQL 8.0 or later (the script uses window functions and recursive CTEs).

In MySQL Workbench, open `student_tracker.sql` and execute the whole script. From a terminal:

```bash
mysql -u root -p < student_tracker.sql
```

The script drops any existing `student_tracker` database and recreates it with sample data.

## Database Schema

| Table | Columns |
|---|---|
| Departments | **department_id** (PK), department_name |
| Students | **student_id** (PK), name, dob, gender, email, phone_number, address, admission_date, department_id (FK) |
| Faculty | **faculty_id** (PK), name, email, phone_number, department_id (FK), experience_years |
| Courses | **course_id** (PK), course_name, faculty_id (FK) |
| Enrollments | **enrollment_id** (PK), student_id (FK), course_id (FK), enrollment_date |
| Attendance | **attendance_id** (PK), student_id (FK), course_id (FK), attendance_date, status |
| Grades | **grade_id** (PK), student_id (FK), course_id (FK), marks_obtained, grade |

The script also creates a view, `StudentAttendance`, which holds each student's attendance percentage.

## Relationships

- A department has many students and many faculty members.
- A faculty member can teach many courses. A course may have no faculty assigned.
- Students and courses are linked many-to-many through `Enrollments`.
- `Attendance` and `Grades` each record a student in a course.

## Data Integrity

- A student cannot enroll in the same course twice (`UNIQUE (student_id, course_id)`).
- Attendance can be marked once per student, course and date.
- Marks must be between 0 and 100.
- Deleting a student also deletes their enrollments, attendance and grades.

## Tasks Covered

| No. | Topic | What the queries do |
|---|---|---|
| 1 | CRUD | Insert records, update contact details, delete a dropped student |
| 2 | WHERE, HAVING, LIMIT | Computer Science students, top 10 scorers, attendance below 75% |
| 3 | AND, OR, NOT | Low attendance and failing, high marks or perfect attendance, unassigned faculty |
| 4 | ORDER BY, GROUP BY | Alphabetical list, students per department, average marks per course |
| 5 | Aggregates | Average attendance, highest and lowest marks, department totals |
| 6 | Keys | Duplicate enrollment prevention, faculty linked to courses |
| 7 | Joins | INNER, LEFT, RIGHT and FULL OUTER joins |
| 8 | Subqueries | Above-average marks, experienced faculty courses, more than 10 absences |
| 9 | Date functions | Monthly trends, years since admission, DD-MM-YYYY format |
| 10 | String functions | Uppercase, trim, replace NULL email |
| 11 | Window functions | Student ranking, cumulative attendance, running enrollment total |
| 12 | CASE | Performance levels and attendance categories |

## Assumptions

- Failing means marks below 40.
- `Late` counts as attended.
- A student's overall marks are the total across all their courses.
- The running enrollment total counts each student once, in the month of their first enrollment.
- `experience_years` was added to `Faculty` for the experience-based query.
- MySQL has no `FULL OUTER JOIN`, so it is emulated with `LEFT JOIN`, `UNION` and `RIGHT JOIN`.
