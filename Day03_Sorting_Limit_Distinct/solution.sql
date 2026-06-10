=============================================================================
 DAY 3: SOLUTIONS
=============================================================================

USE university;

=============================================================================
 EXERCISE 1: ORDER BY
=============================================================================

-- Q1: List all courses sorted by credits (highest first)
SELECT course_code, course_name, credits
FROM courses
ORDER BY credits DESC;

-- Q2: List all students sorted by last_name A-Z, then first_name A-Z
SELECT first_name, last_name, major
FROM students
ORDER BY last_name ASC, first_name ASC;

-- Q3: List instructors sorted by hire_date (oldest first)
SELECT first_name, last_name, hire_date
FROM instructors
ORDER BY hire_date ASC;

=============================================================================
 EXERCISE 2: LIMIT & OFFSET
=============================================================================

-- Q4: Show the top 3 students with the highest GPA
SELECT first_name, last_name, gpa
FROM students
ORDER BY gpa DESC
LIMIT 3;

-- Q5: Show the 4th to 6th highest GPA students (skip 3, show 3)
SELECT first_name, last_name, gpa
FROM students
ORDER BY gpa DESC
LIMIT 3 OFFSET 3;
-- or: LIMIT 3, 3

-- Q6: Show the 5 most recently enrolled students
SELECT first_name, last_name, enrollment_date
FROM students
ORDER BY enrollment_date DESC
LIMIT 5;

=============================================================================
 EXERCISE 3: DISTINCT
=============================================================================

-- Q7: List all unique buildings where departments are located
SELECT DISTINCT building
FROM departments;

-- Q8: List all unique semesters from the courses table
SELECT DISTINCT semester
FROM courses;

-- Q9: Count how many unique majors exist among students
SELECT COUNT(DISTINCT major) AS unique_majors
FROM students;

=============================================================================
 EXERCISE 4: COMBINING CONCEPTS
=============================================================================

-- Q10: Show the 3 most recent students who enrolled (newest first)
SELECT first_name, last_name, enrollment_date
FROM students
ORDER BY enrollment_date DESC
LIMIT 3;

-- Q11: List all unique dept_id values from instructors table, sorted ascending
SELECT DISTINCT dept_id
FROM instructors
ORDER BY dept_id ASC;

-- Q12: Find the 5 courses with the highest max_capacity
SELECT course_code, course_name, max_capacity
FROM courses
ORDER BY max_capacity DESC
LIMIT 5;
