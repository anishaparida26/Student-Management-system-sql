# Student Management System (MySQL)

A beginner-friendly relational database project built with MySQL 8.0. It manages student records, courses, course enrollments, marks and grades.

## Features

- Store student details and course information.
- Track student enrollments, marks and grades.
- Enforce primary-key, foreign-key and unique constraints.
- Generate reports using JOIN, GROUP BY, HAVING and aggregate functions.
- Use a SQL VIEW to combine student, course and result information.
- Includes sample data for testing.

## Database design

### Tables

1. `students` — student profile and contact information.
2. `courses` — course name, instructor and fee.
3. `enrollments` — links students to courses and stores enrollment date, marks and grade.

### Relationships

- One student can have many enrollments.
- One course can have many enrollments.
- `enrollments` connects `students` and `courses` (many-to-many relationship).

## Requirements

- MySQL Server 8.0 or later
- MySQL Workbench 8.0 or later

## How to run

1. Open MySQL Workbench and connect to your local MySQL Server.
2. Open `student_management.sql`.
3. Execute the script (lightning-bolt button). It creates the database, tables, sample records and view.
4. Open `queries.sql` and execute individual queries to explore the reports.
5. Refresh the Schemas panel if `student_management` does not appear immediately.

## Example reports

- Student list by city.
- Course-wise enrollment count.
- Average and highest marks by course.
- Students scoring above 85.
- Students enrolled in more than one course.

## Repository files

- `student_management.sql` — database creation, tables, sample data and view.
- `queries.sql` — example CRUD and reporting queries.

## Notes

The names and records in this project are fictional sample data. Do not use real personal information in the public repository.
