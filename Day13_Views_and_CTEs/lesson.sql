=============================================================================
 DAY 13: VIEWS & COMMON TABLE EXPRESSIONS (CTEs)
=============================================================================
 Views and CTEs help organize complex queries and make them reusable.

USE university;

=============================================================================
 VIEWS - VIRTUAL TABLES
=============================================================================
 A view is a saved SELECT query that acts like a table. It doesn't
 store data - it stores the query definition.

-- Create a simple view
CREATE VIEW student_names AS
SELECT student_id, first_name, last_name, email
FROM students;

-- Use the view like a table
SELECT * FROM student_names;

-- Create a view with a join
CREATE VIEW student_grades AS
SELECT
    s.student_id,
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    c.course_code,
    c.course_name,
    e.grade
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN courses c ON e.course_id = c.course_id;

-- Query the view
SELECT * FROM student_grades;

-- Views can be filtered like tables
SELECT * FROM student_grades
WHERE grade >= 90
ORDER BY grade DESC;

-- Create a view with aggregation
CREATE VIEW department_stats AS
SELECT
    d.dept_id,
    d.dept_name,
    COUNT(DISTINCT s.student_id) AS student_count,
    COUNT(DISTINCT i.instructor_id) AS instructor_count,
    COUNT(DISTINCT c.course_id) AS course_count,
    ROUND(AVG(s.gpa), 2) AS avg_student_gpa,
    ROUND(AVG(i.salary), 2) AS avg_instructor_salary
FROM departments d
LEFT JOIN students s ON d.dept_id = s.dept_id
LEFT JOIN instructors i ON d.dept_id = i.dept_id
LEFT JOIN courses c ON d.dept_id = c.dept_id
GROUP BY d.dept_id;

-- Use the stats view
SELECT * FROM department_stats;

-- Find departments with above-average stats
SELECT * FROM department_stats
WHERE student_count > (
    SELECT AVG(student_count) FROM department_stats
);

-- Replace/update a view
CREATE OR REPLACE VIEW student_names AS
SELECT student_id, first_name, last_name, email, major
FROM students;

-- Drop a view
DROP VIEW IF EXISTS student_names;

=============================================================================
 VIEW OPTIONS
=============================================================================
   WITH CHECK OPTION: prevents INSERT/UPDATE that would make rows
                      invisible through the view

CREATE VIEW cs_students AS
SELECT * FROM students
WHERE major = 'Computer Science'
WITH CHECK OPTION;

-- This works:
INSERT INTO cs_students (first_name, last_name, email, major, enrollment_date)
VALUES ('Zack', 'West', 'zwest@uni.edu', 'Computer Science', '2025-09-01');

-- This would FAIL (major isn't Computer Science):
-- INSERT INTO cs_students (first_name, last_name, email, major, enrollment_date)
-- VALUES ('Aaron', 'East', 'aeast@uni.edu', 'Mathematics', '2025-09-01');

-- Clean up test data
DELETE FROM students WHERE last_name IN ('West', 'East');
DROP VIEW cs_students;

=============================================================================
 CTEs (COMMON TABLE EXPRESSIONS) - WITH CLAUSE
=============================================================================
 A CTE is a temporary named result set that exists only for one query.
 It makes complex queries more readable.

-- Simple CTE
WITH high_gpa_students AS (
    SELECT * FROM students WHERE gpa >= 3.5
)
SELECT first_name, last_name, gpa
FROM high_gpa_students
ORDER BY gpa DESC;

-- CTE with joins
WITH course_enrollments AS (
    SELECT
        c.course_id,
        c.course_code,
        c.course_name,
        COUNT(e.enrollment_id) AS enrollment_count
    FROM courses c
    LEFT JOIN enrollments e ON c.course_id = e.course_id
    GROUP BY c.course_id
)
SELECT *
FROM course_enrollments
WHERE enrollment_count > 0
ORDER BY enrollment_count DESC;

-- Multiple CTEs (comma-separated)
WITH
cs_students AS (
    SELECT * FROM students WHERE major = 'Computer Science'
),
math_students AS (
    SELECT * FROM students WHERE major = 'Mathematics'
)
SELECT 'CS' AS type, first_name, last_name FROM cs_students
UNION ALL
SELECT 'Math' AS type, first_name, last_name FROM math_students;

=============================================================================
 CTEs vs SUBQUERIES - READABILITY COMPARISON
=============================================================================

-- Without CTE (nested subqueries - harder to read)
SELECT major, avg_gpa
FROM (
    SELECT major, ROUND(AVG(gpa), 2) AS avg_gpa
    FROM students
    GROUP BY major
) AS major_avgs
WHERE avg_gpa > 3.4;

-- With CTE (much cleaner)
WITH major_avgs AS (
    SELECT major, ROUND(AVG(gpa), 2) AS avg_gpa
    FROM students
    GROUP BY major
)
SELECT major, avg_gpa
FROM major_avgs
WHERE avg_gpa > 3.4;

=============================================================================
 CTEs FOR MULTI-STEP ANALYSIS
=============================================================================

-- Step 1: Find departments with above-average budgets
-- Step 2: Find instructors in those departments

WITH dept_budgets AS (
    SELECT dept_id, dept_name, budget
    FROM departments
    WHERE budget > (SELECT AVG(budget) FROM departments)
)
SELECT
    d.dept_name,
    d.budget,
    CONCAT(i.first_name, ' ', i.last_name) AS instructor,
    i.salary
FROM dept_budgets d
JOIN instructors i ON d.dept_id = i.dept_id
ORDER BY d.budget DESC, i.salary DESC;

-- Complex multi-step analysis
WITH
student_gpa_ranking AS (
    SELECT
        student_id,
        first_name,
        last_name,
        major,
        gpa,
        ROW_NUMBER() OVER (PARTITION BY major ORDER BY gpa DESC) AS rank
    FROM students
),
top_students AS (
    SELECT * FROM student_gpa_ranking WHERE rank = 1
)
SELECT
    ts.major,
    CONCAT(ts.first_name, ' ', ts.last_name) AS top_student,
    ts.gpa,
    d.dept_name
FROM top_students ts
JOIN departments d ON ts.major LIKE CONCAT('%', d.dept_name, '%')
ORDER BY ts.gpa DESC;

=============================================================================
 RECURSIVE CTEs (ADVANCED)
=============================================================================
 Recursive CTEs reference themselves. Useful for hierarchies, trees,
 sequences, etc.

-- Generate a number sequence 1 to 10
WITH RECURSIVE numbers AS (
    SELECT 1 AS n
    UNION ALL
    SELECT n + 1 FROM numbers WHERE n < 10
)
SELECT * FROM numbers;

-- Generate all dates in 2025
WITH RECURSIVE dates AS (
    SELECT '2025-01-01' AS dt
    UNION ALL
    SELECT DATE_ADD(dt, INTERVAL 1 DAY)
    FROM dates
    WHERE dt < '2025-12-31'
)
SELECT dt FROM dates;

-- Practical: Find course hierarchy (if we had prerequisites)
-- (Conceptual - our schema doesn't have this)
-- WITH RECURSIVE prerequisites AS (
--     SELECT course_id, prerequisite_course_id
--     FROM course_prerequisites
--     WHERE course_id = 1
--     UNION ALL
--     SELECT cp.course_id, cp.prerequisite_course_id
--     FROM course_prerequisites cp
--     JOIN prerequisites p ON cp.course_id = p.prerequisite_course_id
-- )
-- SELECT * FROM prerequisites;

=============================================================================
 VIEW vs CTE - WHEN TO USE WHAT
=============================================================================
 Use VIEW when:
   - You need the same query repeatedly across sessions
   - You want to provide controlled data access
   - You want to simplify complex queries permanently

 Use CTE when:
   - You need a temporary result for one complex query
   - You want to make a query more readable
   - You need recursion (RECURSIVE CTE)
   - You need multiple temporary result sets in one query

=============================================================================
 PRACTICE QUERIES
=============================================================================

-- 1. Create a view showing student names, course codes, and grades
-- 2. Create a view showing department budget summaries
-- 3. Use a CTE to find students with above-average GPAs
-- 4. Use multiple CTEs to find top students per department
-- 5. Create a view that shows instructor workload (courses taught)
-- 6. Use a recursive CTE to generate numbers 10 to 20
