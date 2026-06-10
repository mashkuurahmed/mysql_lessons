=============================================================================
 DAY 3: SORTING, LIMITING & DISTINCT VALUES
=============================================================================

USE university;

=============================================================================
 ORDER BY - SORTING RESULTS
=============================================================================
 ORDER BY sorts the result set by one or more columns.
   ASC  = ascending order (default, smallest first / A-Z)
   DESC = descending order (largest first / Z-A)

-- Sort students alphabetically by last name
SELECT first_name, last_name, gpa
FROM students
ORDER BY last_name;

-- Sort by GPA (highest first)
SELECT first_name, last_name, gpa
FROM students
ORDER BY gpa DESC;

-- Sort by GPA (lowest first - ascending is default)
SELECT first_name, last_name, gpa
FROM students
ORDER BY gpa ASC;

-- Sort by multiple columns
-- First sort by major (A-Z), then by GPA (highest first within each major)
SELECT first_name, last_name, major, gpa
FROM students
ORDER BY major ASC, gpa DESC;

-- Sort by column position (using number instead of name)
SELECT first_name, last_name, gpa
FROM students
ORDER BY 3 DESC;   -- 3 = third column in SELECT (gpa)

-- Sort with expressions
SELECT first_name, last_name, gpa, gpa * 10 AS scaled
FROM students
ORDER BY scaled DESC;

=============================================================================
 LIMIT - PAGINATION / TOP-N RESULTS
=============================================================================
 LIMIT restricts how many rows are returned.

-- Top 5 highest GPAs
SELECT first_name, last_name, gpa
FROM students
ORDER BY gpa DESC
LIMIT 5;

-- Top 3 most recent enrollments (by student_id as proxy)
SELECT student_id, enrollment_date
FROM students
ORDER BY enrollment_date DESC
LIMIT 3;

-- LIMIT with OFFSET (for pagination)
-- Skip the first 5 rows, then show the next 5
SELECT first_name, last_name, gpa
FROM students
ORDER BY gpa DESC
LIMIT 5 OFFSET 5;

-- Shorthand: LIMIT 5, 5 (skip 5, show 5)
-- Notice: LIMIT offset, count
SELECT first_name, last_name, gpa
FROM students
ORDER BY gpa DESC
LIMIT 5, 5;

=============================================================================
 DISTINCT - UNIQUE VALUES
=============================================================================
 SELECT DISTINCT removes duplicate rows from the result.

-- List all unique majors
SELECT DISTINCT major
FROM students;

-- List all unique credit values for courses
SELECT DISTINCT credits
FROM courses
ORDER BY credits;

-- Distinct combinations (unique major + dept_id pairs)
SELECT DISTINCT major, dept_id
FROM students
ORDER BY major;

-- Count of distinct values
SELECT COUNT(DISTINCT major) AS unique_majors
FROM students;

=============================================================================
 COMBINING ALL CLAUSES
=============================================================================
 Order matters in SQL:
   1. SELECT
   2. FROM
   3. WHERE
   4. ORDER BY
   5. LIMIT

-- Top 5 Computer Science students with highest GPA
SELECT first_name, last_name, major, gpa
FROM students
WHERE major = 'Computer Science'
ORDER BY gpa DESC
LIMIT 5;

-- The 3rd and 4th highest paid instructors in Computer Science
SELECT first_name, last_name, salary
FROM instructors
WHERE dept_id = 1
ORDER BY salary DESC
LIMIT 2 OFFSET 2;

=============================================================================
 PRACTICE QUERIES
=============================================================================

-- 1. List all students sorted by enrollment_date (newest first)
-- 2. Show the 3 students with the lowest GPA
-- 3. List all distinct departments (dept_id) from the students table
-- 4. Show the 5 most recently hired instructors
-- 5. Skip the first 10 students, then show the next 5 sorted alphabetically
-- 6. List all distinct semesters from the courses table
