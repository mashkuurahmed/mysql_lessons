=============================================================================
 DAY 7: AGGREGATION & GROUP BY
=============================================================================
 Aggregate functions summarize many rows into a single result.
 Perfect for data analysis and reporting.

USE university;

=============================================================================
 AGGREGATE FUNCTIONS
=============================================================================
   COUNT()   Counts the number of rows
   SUM()     Adds up values
   AVG()     Calculates the average
   MIN()     Finds the minimum value
   MAX()     Finds the maximum value

-- COUNT all students
SELECT COUNT(*) AS total_students FROM students;

-- COUNT with condition
SELECT COUNT(*) AS cs_students
FROM students
WHERE major = 'Computer Science';

-- COUNT non-NULL values in a column
SELECT COUNT(phone) AS students_with_phone FROM students;
-- vs COUNT(*) which counts all rows

-- SUM total credits earned by all students
SELECT SUM(credits_earned) AS total_credits FROM students;

-- AVG of all GPAs
SELECT AVG(gpa) AS average_gpa FROM students;

-- MIN and MAX
SELECT MIN(gpa) AS lowest_gpa, MAX(gpa) AS highest_gpa FROM students;

-- Combined in one query
SELECT
    COUNT(*)        AS total_students,
    AVG(gpa)        AS avg_gpa,
    MIN(gpa)        AS min_gpa,
    MAX(gpa)        AS max_gpa,
    SUM(credits_earned) AS total_credits
FROM students;

-- Aggregate with WHERE (filters first, then aggregates)
SELECT
    COUNT(*)    AS cs_students,
    AVG(gpa)    AS cs_avg_gpa,
    MAX(gpa)    AS cs_max_gpa
FROM students
WHERE major = 'Computer Science';

-- Average grade from enrollments
SELECT
    AVG(grade) AS avg_grade,
    MIN(grade) AS min_grade,
    MAX(grade) AS max_grade,
    COUNT(*)   AS total_enrollments
FROM enrollments;

=============================================================================
 GROUP BY - GROUPING ROWS
=============================================================================
 GROUP BY divides rows into groups and applies aggregate functions to each.

-- Average GPA by major
SELECT
    major,
    COUNT(*) AS students,
    AVG(gpa) AS avg_gpa
FROM students
GROUP BY major;

-- Count of courses by department
SELECT
    dept_id,
    COUNT(*) AS course_count
FROM courses
GROUP BY dept_id;

-- Better: join with department name
SELECT
    d.dept_name,
    COUNT(c.course_id) AS course_count
FROM courses c
JOIN departments d ON c.dept_id = d.dept_id
GROUP BY d.dept_name;

-- Total budget by building
SELECT
    building,
    SUM(budget) AS total_budget
FROM departments
GROUP BY building;

-- Average salary by department
SELECT
    d.dept_name,
    COUNT(*) AS instructor_count,
    ROUND(AVG(i.salary), 2) AS avg_salary,
    ROUND(SUM(i.salary), 2) AS total_salary
FROM instructors i
JOIN departments d ON i.dept_id = d.dept_id
GROUP BY d.dept_name;

=============================================================================
 GROUP BY WITH MULTIPLE COLUMNS
=============================================================================

-- Group by major AND dept_id
SELECT
    major,
    dept_id,
    COUNT(*) AS student_count,
    AVG(gpa) AS avg_gpa
FROM students
GROUP BY major, dept_id;

-- Count of courses by department AND semester
SELECT
    dept_id,
    semester,
    COUNT(*) AS course_count
FROM courses
GROUP BY dept_id, semester
ORDER BY dept_id, semester;

=============================================================================
 HAVING - FILTERING GROUPS
=============================================================================
 WHERE filters rows BEFORE grouping.
 HAVING filters groups AFTER grouping.
 You CANNOT use aggregate functions in WHERE.

-- This works: WHERE filters individual rows
SELECT major, AVG(gpa) AS avg_gpa
FROM students
WHERE gpa > 3.0      -- Filter individual students
GROUP BY major;

-- This is WRONG: SUM cannot be used in WHERE
-- SELECT dept_id, SUM(budget)
-- FROM departments
-- WHERE SUM(budget) > 500000   -- ERROR!
-- GROUP BY dept_id;

-- Use HAVING to filter groups instead
SELECT
    major,
    COUNT(*) AS student_count,
    AVG(gpa) AS avg_gpa
FROM students
GROUP BY major
HAVING COUNT(*) >= 2;    -- Only majors with 2+ students

-- HAVING with aggregate conditions
SELECT
    dept_id,
    AVG(salary) AS avg_salary
FROM instructors
GROUP BY dept_id
HAVING AVG(salary) > 80000;

-- WHERE + GROUP BY + HAVING combined
SELECT
    major,
    COUNT(*) AS student_count,
    ROUND(AVG(gpa), 2) AS avg_gpa
FROM students
WHERE gpa >= 2.0           -- Only include students with GPA >= 2.0
GROUP BY major
HAVING COUNT(*) >= 2       -- Only show majors with 2+ qualifying students
ORDER BY avg_gpa DESC;     -- Sort by average GPA descending

=============================================================================
 ORDER OF EXECUTION (Important!)
=============================================================================
   1. FROM      - Identify the table
   2. WHERE     - Filter rows
   3. GROUP BY  - Group rows
   4. HAVING    - Filter groups
   5. SELECT    - Choose columns
   6. ORDER BY  - Sort results
   7. LIMIT     - Limit rows

=============================================================================
 PRACTICE QUERIES
=============================================================================

-- 1. Count how many students are in each major
-- 2. Find the average GPA per department (use department names)
-- 3. Count how many courses each instructor teaches
-- 4. Find the minimum and maximum grade in enrollments
-- 5. Show departments with total budget over $800,000
-- 6. Find majors with an average GPA above 3.4
