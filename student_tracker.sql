DROP DATABASE IF EXISTS student_tracker;
CREATE DATABASE student_tracker;
USE student_tracker;

CREATE TABLE Departments (
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    dob DATE,
    gender VARCHAR(10),
    email VARCHAR(100) UNIQUE,
    phone_number VARCHAR(15),
    address VARCHAR(200),
    admission_date DATE,
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES Departments(department_id)
);

CREATE TABLE Faculty (
    faculty_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone_number VARCHAR(15),
    department_id INT,
    experience_years INT DEFAULT 0,
    FOREIGN KEY (department_id) REFERENCES Departments(department_id)
);

CREATE TABLE Courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL,
    faculty_id INT NULL,
    FOREIGN KEY (faculty_id) REFERENCES Faculty(faculty_id) ON DELETE SET NULL
);

CREATE TABLE Enrollments (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enrollment_date DATE,
    UNIQUE (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES Students(student_id) ON DELETE CASCADE,
    FOREIGN KEY (course_id) REFERENCES Courses(course_id) ON DELETE CASCADE
);

CREATE TABLE Attendance (
    attendance_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    attendance_date DATE NOT NULL,
    status ENUM('Present', 'Absent', 'Late') NOT NULL,
    UNIQUE (student_id, course_id, attendance_date),
    FOREIGN KEY (student_id) REFERENCES Students(student_id) ON DELETE CASCADE,
    FOREIGN KEY (course_id) REFERENCES Courses(course_id) ON DELETE CASCADE
);

CREATE TABLE Grades (
    grade_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    marks_obtained DECIMAL(5,2) CHECK (marks_obtained BETWEEN 0 AND 100),
    grade CHAR(2),
    UNIQUE (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES Students(student_id) ON DELETE CASCADE,
    FOREIGN KEY (course_id) REFERENCES Courses(course_id) ON DELETE CASCADE
);

INSERT INTO Departments (department_name) VALUES
('Computer Science'), ('Information Technology'), ('Electronics');

INSERT INTO Students (name, dob, gender, email, phone_number, address, admission_date, department_id) VALUES
('  Aarav Shah  ', '2007-03-12', 'Male', 'aarav@example.com', '9000000001', 'Ahmedabad', '2024-07-10', 1),
('Diya Patel', '2007-05-20', 'Female', 'diya@example.com', '9000000002', 'Surat', '2024-07-12', 1),
('Vivaan Mehta', '2006-11-02', 'Male', NULL, '9000000003', 'Vadodara', '2023-07-15', 2),
('Anaya Joshi', '2007-01-18', 'Female', 'anaya@example.com', '9000000004', 'Rajkot', '2025-07-08', 1),
('Kabir Desai', '2006-09-25', 'Male', 'kabir@example.com', '9000000005', 'Ahmedabad', '2023-07-20', 3),
('Isha Trivedi', '2007-07-07', 'Female', 'isha@example.com', '9000000006', 'Gandhinagar', '2025-07-11', 2),
('Arjun Rana', '2006-12-30', 'Male', 'arjun@example.com', '9000000007', 'Anand', '2024-07-09', 1),
('Meera Nair', '2007-04-14', 'Female', NULL, '9000000008', 'Ahmedabad', '2024-07-18', 3),
('Rohan Iyer', '2006-08-05', 'Male', 'rohan@example.com', '9000000009', 'Bhavnagar', '2023-07-13', 2),
('Saanvi Bhatt', '2007-02-22', 'Female', 'saanvi@example.com', '9000000010', 'Jamnagar', '2025-07-16', 1),
('Yash Parmar', '2007-06-09', 'Male', 'yash@example.com', '9000000011', 'Mehsana', '2026-07-10', 1),
('Tara Kapoor', '2007-10-01', 'Female', 'tara@example.com', '9000000012', 'Ahmedabad', '2026-07-12', 3),
('Neel Vyas', '2006-10-10', 'Male', 'neel@example.com', '9000000013', 'Surat', '2024-07-10', 2);

INSERT INTO Faculty (name, email, phone_number, department_id, experience_years) VALUES
('Dr. Kavita Sharma', 'kavita@example.com', '9100000001', 1, 12),
('Prof. Manish Dave', 'manish@example.com', '9100000002', 1, 6),
('Prof. Ritu Pandya', 'ritu@example.com', '9100000003', 2, 3),
('Dr. Sanjay Kulkarni', 'sanjay@example.com', '9100000004', 3, 9),
('Prof. Neha Gandhi', 'neha@example.com', '9100000005', 2, 2);

INSERT INTO Courses (course_name, faculty_id) VALUES
('Database Management Systems', 1),
('Python Programming', 2),
('Web Development', 3),
('Digital Electronics', 4),
('Machine Learning', NULL);

INSERT INTO Enrollments (student_id, course_id, enrollment_date) VALUES
(1, 1, '2026-07-15'), (1, 2, '2026-07-15'), (2, 1, '2026-07-16'), (2, 2, '2026-07-16'),
(3, 3, '2026-07-20'), (4, 1, '2026-08-01'), (5, 4, '2026-08-03'), (6, 3, '2026-08-05'),
(7, 2, '2026-09-02'), (8, 4, '2026-09-04'), (9, 3, '2026-09-10'), (10, 1, '2026-10-01'),
(12, 4, '2026-10-05'), (13, 3, '2026-07-20');

INSERT INTO Attendance (student_id, course_id, attendance_date, status)
WITH RECURSIVE days AS (
    SELECT 1 AS n
    UNION ALL
    SELECT n + 1 FROM days WHERE n < 14
)
SELECT e.student_id, e.course_id,
       DATE_ADD(IF(d.n <= 7, '2026-10-05', '2026-11-02'), INTERVAL ((d.n - 1) % 7) DAY),
       CASE
           WHEN e.student_id IN (1, 2) THEN 'Present'
           WHEN e.student_id = 4 AND d.n > 3 THEN 'Absent'
           WHEN e.student_id = 6 AND d.n > 9 THEN 'Absent'
           WHEN e.student_id = 9 AND d.n > 6 THEN 'Absent'
           WHEN d.n % 7 = 0 THEN 'Absent'
           WHEN d.n % 5 = 0 THEN 'Late'
           ELSE 'Present'
       END
FROM Enrollments e
CROSS JOIN days d;

INSERT INTO Grades (student_id, course_id, marks_obtained, grade) VALUES
(1, 1, 95, 'A+'), (1, 2, 92, 'A+'), (2, 1, 88, 'A'), (2, 2, 91, 'A+'),
(3, 3, 76, 'B'), (4, 1, 32, 'F'), (5, 4, 81, 'A'), (6, 3, 67, 'C'),
(7, 2, 73, 'B'), (8, 4, 94, 'A+'), (9, 3, 38, 'F'), (10, 1, 84, 'A'),
(13, 3, 55, 'D');

UPDATE Students
SET phone_number = '9999999999', email = 'diya.patel@example.com', address = 'Ahmedabad'
WHERE student_id = 2;

DELETE FROM Students WHERE student_id = 13;

CREATE OR REPLACE VIEW StudentAttendance AS
SELECT s.student_id, s.name,
       ROUND(100 * SUM(a.status IN ('Present', 'Late')) / COUNT(*), 2) AS attendance_percentage
FROM Students s
JOIN Attendance a ON s.student_id = a.student_id
GROUP BY s.student_id, s.name;

SELECT s.*
FROM Students s
JOIN Departments d ON s.department_id = d.department_id
WHERE d.department_name = 'Computer Science';

SELECT s.student_id, s.name, SUM(g.marks_obtained) AS total_marks
FROM Students s
JOIN Grades g ON s.student_id = g.student_id
GROUP BY s.student_id, s.name
ORDER BY total_marks DESC
LIMIT 10;

SELECT student_id, name, ROUND(100 * SUM(status <> 'Absent') / COUNT(*), 2) AS attendance_percentage
FROM Students
JOIN Attendance USING (student_id)
GROUP BY student_id, name
HAVING attendance_percentage < 75;

SELECT DISTINCT v.student_id, v.name, v.attendance_percentage, g.marks_obtained
FROM StudentAttendance v
JOIN Grades g ON v.student_id = g.student_id
WHERE v.attendance_percentage < 50 AND g.marks_obtained < 40;

SELECT DISTINCT v.student_id, v.name, v.attendance_percentage
FROM StudentAttendance v
LEFT JOIN Grades g ON v.student_id = g.student_id
WHERE g.marks_obtained > 90 OR v.attendance_percentage = 100;

SELECT *
FROM Faculty
WHERE faculty_id NOT IN (SELECT faculty_id FROM Courses WHERE faculty_id IS NOT NULL);

SELECT * FROM Students ORDER BY TRIM(name);

SELECT d.department_name, COUNT(s.student_id) AS student_count
FROM Departments d
LEFT JOIN Students s ON d.department_id = s.department_id
GROUP BY d.department_id, d.department_name;

SELECT c.course_name, ROUND(AVG(g.marks_obtained), 2) AS average_marks
FROM Courses c
LEFT JOIN Grades g ON c.course_id = g.course_id
GROUP BY c.course_id, c.course_name;

SELECT ROUND(AVG(attendance_percentage), 2) AS average_attendance
FROM StudentAttendance;

SELECT c.course_name, MAX(g.marks_obtained) AS highest_marks, MIN(g.marks_obtained) AS lowest_marks
FROM Courses c
JOIN Grades g ON c.course_id = g.course_id
GROUP BY c.course_id, c.course_name;

SELECT department_id, COUNT(*) AS total_students
FROM Students
GROUP BY department_id;

INSERT IGNORE INTO Enrollments (student_id, course_id, enrollment_date)
VALUES (1, 1, '2026-10-10');

SELECT c.course_name, f.name AS faculty_name
FROM Courses c
JOIN Faculty f ON c.faculty_id = f.faculty_id;

SELECT s.student_id, s.name, s.email, d.department_name
FROM Students s
INNER JOIN Departments d ON s.department_id = d.department_id;

SELECT s.student_id, s.name
FROM Students s
LEFT JOIN Enrollments e ON s.student_id = e.student_id
WHERE e.enrollment_id IS NULL;

SELECT c.course_id, c.course_name
FROM Faculty f
RIGHT JOIN Courses c ON f.faculty_id = c.faculty_id
WHERE f.faculty_id IS NULL;

SELECT s.student_id, s.name
FROM Students s
LEFT JOIN Grades g ON s.student_id = g.student_id
WHERE g.grade_id IS NULL
UNION
SELECT s.student_id, s.name
FROM Students s
RIGHT JOIN Grades g ON s.student_id = g.student_id
WHERE g.grade_id IS NULL;

SELECT s.student_id, s.name, g.course_id, g.marks_obtained
FROM Students s
JOIN Grades g ON s.student_id = g.student_id
WHERE g.marks_obtained > (SELECT AVG(marks_obtained) FROM Grades);

SELECT course_id, course_name
FROM Courses
WHERE faculty_id IN (SELECT faculty_id FROM Faculty WHERE experience_years >= 5);

SELECT student_id, name
FROM Students
WHERE student_id IN (
    SELECT student_id
    FROM Attendance
    WHERE status = 'Absent'
    GROUP BY student_id
    HAVING COUNT(*) > 10
);

SELECT MONTH(attendance_date) AS month_number,
       MONTHNAME(attendance_date) AS month_name,
       ROUND(100 * SUM(status <> 'Absent') / COUNT(*), 2) AS attendance_percentage
FROM Attendance
GROUP BY MONTH(attendance_date), MONTHNAME(attendance_date)
ORDER BY month_number;

SELECT name, admission_date,
       TIMESTAMPDIFF(YEAR, admission_date, CURDATE()) AS years_since_admission
FROM Students;

SELECT attendance_id, DATE_FORMAT(attendance_date, '%d-%m-%Y') AS formatted_date, status
FROM Attendance;

SELECT UPPER(name) AS faculty_name FROM Faculty;

SELECT student_id, TRIM(name) AS trimmed_name FROM Students;

SELECT student_id, name, IFNULL(email, 'Email Not Provided') AS email FROM Students;

SELECT s.student_id, s.name, SUM(g.marks_obtained) AS overall_marks,
       RANK() OVER (ORDER BY SUM(g.marks_obtained) DESC) AS student_rank
FROM Students s
JOIN Grades g ON s.student_id = g.student_id
GROUP BY s.student_id, s.name;

SELECT course_id, attendance_date,
       ROUND(100 * SUM(SUM(status <> 'Absent')) OVER (PARTITION BY course_id ORDER BY attendance_date)
             / SUM(COUNT(*)) OVER (PARTITION BY course_id ORDER BY attendance_date), 2)
       AS cumulative_percentage
FROM Attendance
GROUP BY course_id, attendance_date
ORDER BY course_id, attendance_date;

SELECT enrollment_month, new_students,
       SUM(new_students) OVER (ORDER BY enrollment_month) AS running_total
FROM (
    SELECT DATE_FORMAT(first_date, '%Y-%m') AS enrollment_month, COUNT(*) AS new_students
    FROM (
        SELECT student_id, MIN(enrollment_date) AS first_date
        FROM Enrollments
        GROUP BY student_id
    ) AS f
    GROUP BY DATE_FORMAT(first_date, '%Y-%m')
) AS m;

SELECT s.name, g.course_id, g.marks_obtained,
       CASE
           WHEN g.marks_obtained > 90 THEN 'Excellent'
           WHEN g.marks_obtained BETWEEN 75 AND 90 THEN 'Good'
           ELSE 'Needs Improvement'
       END AS performance_level
FROM Students s
JOIN Grades g ON s.student_id = g.student_id;

SELECT name, attendance_percentage,
       CASE
           WHEN attendance_percentage > 80 THEN 'Regular'
           WHEN attendance_percentage >= 50 THEN 'Irregular'
           ELSE 'Defaulter'
       END AS attendance_category
FROM StudentAttendance;
