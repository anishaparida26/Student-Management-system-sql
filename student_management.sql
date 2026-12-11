-- Student Management System
-- MySQL 8.0+
-- Run this file in MySQL Workbench.

CREATE DATABASE IF NOT EXISTS student_management;
USE student_management;

-- Drop child tables first so the script can be safely re-run.
DROP VIEW IF EXISTS student_result_summary;
DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS students;

CREATE TABLE students (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    date_of_birth DATE,
    city VARCHAR(50)
);

CREATE TABLE courses (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    instructor_name VARCHAR(100) NOT NULL,
    course_fee DECIMAL(10, 2) NOT NULL CHECK (course_fee >= 0)
);

CREATE TABLE enrollments (
    enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enrollment_date DATE NOT NULL,
    marks DECIMAL(5, 2),
    grade VARCHAR(2),
    CONSTRAINT fk_enrollment_student
        FOREIGN KEY (student_id) REFERENCES students(student_id)
        ON DELETE CASCADE,
    CONSTRAINT fk_enrollment_course
        FOREIGN KEY (course_id) REFERENCES courses(course_id)
        ON DELETE CASCADE,
    CONSTRAINT uq_student_course UNIQUE (student_id, course_id),
    CONSTRAINT chk_marks CHECK (marks IS NULL OR (marks BETWEEN 0 AND 100))
);

INSERT INTO students (first_name, last_name, email, date_of_birth, city) VALUES
('Aarav', 'Sharma', 'aarav.sharma@example.com', '2003-04-12', 'Bhubaneswar'),
('Diya', 'Patel', 'diya.patel@example.com', '2002-09-25', 'Cuttack'),
('Rohan', 'Das', 'rohan.das@example.com', '2003-01-18', 'Ranchi'),
('Ananya', 'Singh', 'ananya.singh@example.com', '2002-11-03', 'Bhubaneswar'),
('Kabir', 'Rao', 'kabir.rao@example.com', '2003-07-21', 'Jamshedpur');

INSERT INTO courses (course_name, instructor_name, course_fee) VALUES
('Database Management Systems', 'Neha Verma', 4500.00),
('Python Programming', 'Amit Kumar', 5000.00),
('Web Development', 'Priya Nair', 4000.00),
('Data Structures', 'Rahul Mehta', 4800.00);

INSERT INTO enrollments (student_id, course_id, enrollment_date, marks, grade) VALUES
(1, 1, '2026-01-10', 88.50, 'A'),
(1, 2, '2026-01-12', 91.00, 'A+'),
(2, 1, '2026-01-10', 76.00, 'B'),
(2, 3, '2026-01-15', 84.00, 'A'),
(3, 2, '2026-01-12', 69.50, 'B'),
(3, 4, '2026-01-18', 73.00, 'B'),
(4, 1, '2026-01-10', 95.00, 'A+'),
(4, 3, '2026-01-15', 89.00, 'A'),
(5, 4, '2026-01-18', 81.50, 'A');

-- A view combining student, course and result information.
CREATE VIEW student_result_summary AS
SELECT
    s.student_id,
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    c.course_name,
    e.enrollment_date,
    e.marks,
    e.grade
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN courses c ON e.course_id = c.course_id;

-- Verify the sample data and view.
SELECT * FROM students;
SELECT * FROM courses;
SELECT * FROM enrollments;
SELECT * FROM student_result_summary;
