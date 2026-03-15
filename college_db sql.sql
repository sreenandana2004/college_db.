-- Create Database
CREATE DATABASE college_db;

-- Use Database
USE college_db;

-- Create Students Table
CREATE TABLE students(
student_id INT PRIMARY KEY,
name VARCHAR(50),
age INT
);

-- Create Courses Table
CREATE TABLE courses(
course_id INT PRIMARY KEY,
course_name VARCHAR(50),
fee INT
);

-- Create Enrollments Table
CREATE TABLE enrollments(
enroll_id INT PRIMARY KEY,
student_id INT,
course_id INT
);

-- Insert Students
INSERT INTO students VALUES
(1,'Rahul',20),
(2,'Aisha',21),
(3,'Arjun',19),
(4,'Meera',22);

-- Insert Courses
INSERT INTO courses VALUES
(101,'Python',5000),
(102,'SQL',4000),
(103,'Data Analytics',6000);

-- Insert Enrollments
INSERT INTO enrollments VALUES
(1,1,101),
(2,2,102),
(3,3,103),
(4,4,101);

-- Display Students
SELECT * FROM students;

-- Display Courses
SELECT * FROM courses;

-- Join Query (Student + Course)
SELECT students.name, courses.course_name
FROM students
JOIN enrollments
ON students.student_id = enrollments.student_id
JOIN courses
ON courses.course_id = enrollments.course_id;

-- Count Students
SELECT COUNT(*) FROM students;

-- Update Student Age
UPDATE students
SET age = 23
WHERE student_id = 4;

-- Delete Student
DELETE FROM students
WHERE student_id = 3;