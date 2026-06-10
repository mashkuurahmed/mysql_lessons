=============================================================================
 DAY 8: INNER JOIN - CONNECTING TABLES
=============================================================================
 So far we've queried one table at a time. JOINS let us combine data
 from multiple tables based on relationships between them.

USE university;

=============================================================================
 WHY JOIN?
=============================================================================
 Our students table has dept_id, but what if we want the department NAME?
 Without a join, we'd need two queries:
   Query 1: SELECT dept_id FROM students WHERE student_id = 1;  -> returns 1
   Query 2: SELECT dept_name FROM departments WHERE dept_id = 1; -> 'Computer Science'

 With a JOIN, we get it in one query.

=============================================================================
 INNER JOIN SYNTAX
=============================================================================
 INNER JOIN returns rows where there is a match in BOTH tables.

   SELECT columns
   FROM table1
   INNER JOIN table2 ON table1.common_column = table2.common_column;

-- Simple join: students + departments
SELECT s.first_name, s.last_name, s.major, d.dept_name
FROM students s
INNER JOIN departments d ON s.dept_id = d.dept_id;

 Note: 's' and 'd' are table aliases (like column aliases).
 They make queries shorter and more readable.

-- Without aliases (more typing, same result)
SELECT students.first_name, students.last_name, departments.dept_name
FROM students
INNER JOIN departments ON students.dept_id = departments.dept_id;

=============================================================================
 DIFFERENT TYPES OF JOINS (Preview)
=============================================================================
   INNER JOIN:  Returns only matching rows from both tables
   LEFT JOIN:   Returns all rows from left table, matching from right
   RIGHT JOIN:  Returns all rows from right table, matching from left
   (Covered more in Day 9)

=============================================================================
 JOINING MULTIPLE TABLES
=============================================================================

-- Join 3 tables: students + enrollments + courses
SELECT
    s.first_name,
    s.last_name,
    c.course_code,
    c.course_name,
    e.grade
FROM students s
INNER JOIN enrollments e ON s.student_id = e.student_id
INNER JOIN courses c ON e.course_id = c.course_id;

-- Join 4 tables: students -> enrollments -> courses -> departments
SELECT
    s.first_name,
    s.last_name,
    c.course_code,
    c.course_name,
    e.grade,
    d.dept_name AS course_department
FROM students s
INNER JOIN enrollments e ON s.student_id = e.student_id
INNER JOIN courses c ON e.course_id = c.course_id
INNER JOIN departments d ON c.dept_id = d.dept_id;

-- Show instructors with their department names
SELECT
    CONCAT(i.first_name, ' ', i.last_name) AS instructor,
    d.dept_name,
    i.salary
FROM instructors i
INNER JOIN departments d ON i.dept_id = d.dept_id;

-- Courses with instructor names
SELECT
    c.course_code,
    c.course_name,
    CONCAT(i.first_name, ' ', i.last_name) AS instructor
FROM courses c
INNER JOIN instructors i ON c.instructor_id = i.instructor_id;

=============================================================================
 JOIN WITH AGGREGATION
=============================================================================

-- Average grade per student (with names)
SELECT
    s.first_name,
    s.last_name,
    COUNT(e.enrollment_id) AS courses_taken,
    ROUND(AVG(e.grade), 2) AS avg_grade
FROM students s
INNER JOIN enrollments e ON s.student_id = e.student_id
GROUP BY s.student_id
ORDER BY avg_grade DESC;

-- Total students per department
SELECT
    d.dept_name,
    COUNT(s.student_id) AS student_count
FROM departments d
INNER JOIN students s ON d.dept_id = s.dept_id
GROUP BY d.dept_name
ORDER BY student_count DESC;

-- Average salary by department
SELECT
    d.dept_name,
    ROUND(AVG(i.salary), 2) AS avg_salary,
    COUNT(i.instructor_id) AS instructor_count
FROM departments d
INNER JOIN instructors i ON d.dept_id = i.dept_id
GROUP BY d.dept_name
ORDER BY avg_salary DESC;

=============================================================================
 JOIN WITH WHERE, ORDER BY, LIMIT
=============================================================================

-- Top 5 highest grades with student and course info
SELECT
    CONCAT(s.first_name, ' ', s.last_name) AS student,
    c.course_code,
    c.course_name,
    e.grade
FROM students s
INNER JOIN enrollments e ON s.student_id = e.student_id
INNER JOIN courses c ON e.course_id = c.course_id
ORDER BY e.grade DESC
LIMIT 5;

-- Computer Science students and their courses
SELECT
    s.first_name,
    s.last_name,
    c.course_code,
    c.course_name,
    e.grade
FROM students s
INNER JOIN enrollments e ON s.student_id = e.student_id
INNER JOIN courses c ON e.course_id = c.course_id
WHERE s.major = 'Computer Science'
ORDER BY s.last_name, c.course_code;

-- Instructors hired after 2015 and their departments
SELECT
    i.first_name,
    i.last_name,
    d.dept_name,
    i.hire_date
FROM instructors i
INNER JOIN departments d ON i.dept_id = d.dept_id
WHERE YEAR(i.hire_date) >= 2015
ORDER BY i.hire_date;

=============================================================================
 SELF-JOIN (Preview)
=============================================================================
 A table joined to itself. We need this in Day 9, but here's a quick
 example: finding courses that are in the same department.

SELECT
    a.course_code AS course_1,
    b.course_code AS course_2,
    a.dept_id
FROM courses a
INNER JOIN courses b ON a.dept_id = b.dept_id
    AND a.course_id < b.course_id
ORDER BY a.dept_id;

=============================================================================
 PRACTICE QUERIES
=============================================================================

-- 1. Show all students with their department names
-- 2. Show all courses with their instructor names
-- 3. Show each enrollment with student name, course code, and grade
-- 4. Find the average grade per department
-- 5. List instructors and how many courses they teach (use LEFT JOIN)
-- 6. Show the top 3 students by average grade (among those with grades)
