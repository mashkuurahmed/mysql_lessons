=============================================================================
 DAY 1: SOLUTIONS
=============================================================================

=============================================================================
 EXERCISE 1: DATABASE EXPLORATION
=============================================================================

-- Q1: Show all databases on your MySQL server
SHOW DATABASES;

-- Q2: Switch to the university database
USE university;

-- Q3: List all tables in the university database
SHOW TABLES;

=============================================================================
 EXERCISE 2: TABLE STRUCTURE
=============================================================================

-- Q4: Describe the structure of the 'students' table
DESCRIBE students;
-- or: DESC students;

-- Q5: Describe the structure of the 'courses' table
DESCRIBE courses;

-- Q6: Describe the structure of the 'enrollments' table
DESC enrollments;

=============================================================================
 EXERCISE 3: BASIC SELECT QUERIES
=============================================================================

-- Q7: Select all columns from the 'departments' table
SELECT * FROM departments;

-- Q8: Select only the course_code and course_name from the 'courses' table
SELECT course_code, course_name FROM courses;

-- Q9: Select the first_name, last_name, and email of all instructors
SELECT first_name, last_name, email FROM instructors;

-- Q10: Select the student_id and gpa from the 'students' table
SELECT student_id, gpa FROM students;

=============================================================================
 EXERCISE 4: SYSTEM FUNCTIONS
=============================================================================

-- Q11: Display the current MySQL user
SELECT USER();

-- Q12: Display the current database name
SELECT DATABASE();

-- Q13: Perform this calculation: 25 * 4 + 100
SELECT 25 * 4 + 100 AS result;
-- Expected output: 200
