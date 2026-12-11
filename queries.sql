-- Student Management System: practice and reporting queries
USE student_management;

-- 1. Display all students.
SELECT * FROM students;

-- 2. Find students from Bhubaneswar.
SELECT student_id, first_name, last_name, email
FROM students
WHERE city = 'Bhubaneswar';

-- 3. Display each student's enrolled courses and marks (INNER JOIN).
SELECT
    s.student_id,
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    c.course_name,
    e.marks,
    e.grade
FROM students s
INNER JOIN enrollments e ON s.student_id = e.student_id
INNER JOIN courses c ON e.course_id = c.course_id
ORDER BY student_name, c.course_name;

-- 4. Count students enrolled in each course.
SELECT
    c.course_name,
    COUNT(e.student_id) AS total_students
FROM courses c
LEFT JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name
ORDER BY total_students DESC;

-- 5. Calculate average marks for each course.
SELECT
    c.course_name,
    ROUND(AVG(e.marks), 2) AS average_marks
FROM courses c
JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name;

-- 6. Find students scoring above 85.
SELECT
    s.first_name,
    s.last_name,
    c.course_name,
    e.marks
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN courses c ON e.course_id = c.course_id
WHERE e.marks > 85
ORDER BY e.marks DESC;

-- 7. Find the highest mark in each course.
SELECT
    c.course_name,
    MAX(e.marks) AS highest_marks
FROM courses c
JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name;

-- 8. Find students enrolled in more than one course.
SELECT
    s.student_id,
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    COUNT(e.course_id) AS courses_enrolled
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
GROUP BY s.student_id, s.first_name, s.last_name
HAVING COUNT(e.course_id) > 1;

-- 9. Update a student's city (example).
-- UPDATE students SET city = 'Puri' WHERE student_id = 1;

-- 10. Insert a new student (example).
-- INSERT INTO students (first_name, last_name, email, date_of_birth, city)
-- VALUES ('Meera', 'Jain', 'meera.jain@example.com', '2003-05-14', 'Puri');

-- 11. Delete an enrollment (example; does not delete the student).
-- DELETE FROM enrollments WHERE enrollment_id = 9;

-- 12. Read from the view.
SELECT * FROM student_result_summary ORDER BY student_name, course_name;
