=============================================================================
 DAY 10: SUBQUERIES
=============================================================================
 A subquery is a query inside another query. It's a powerful tool for
 multi-step analysis in a single statement.

USE university;

=============================================================================
 SUBQUERY IN WHERE (MOST COMMON)
=============================================================================

-- Find students with GPA above average
-- Step 1 (inner): Calculate average GPA
-- Step 2 (outer): Find students with GPA > that value

SELECT first_name, last_name, gpa
FROM students
WHERE gpa > (SELECT AVG(gpa) FROM students);

-- How it works:
-- 1. MySQL runs (SELECT AVG(gpa) FROM students) first -> ~3.39
-- 2. Then it runs: SELECT ... WHERE gpa > 3.39

-- Find courses taught by instructors with salary > $90,000
SELECT course_code, course_name
FROM courses
WHERE instructor_id IN (
    SELECT instructor_id
    FROM instructors
    WHERE salary > 90000
);

-- Compare with JOIN version (same result)
SELECT c.course_code, c.course_name
FROM courses c
INNER JOIN instructors i ON c.instructor_id = i.instructor_id
WHERE i.salary > 90000;

=============================================================================
 SUBQUERY WITH IN / NOT IN
=============================================================================

-- Find students enrolled in specific courses (using course codes)
SELECT first_name, last_name
FROM students
WHERE student_id IN (
    SELECT student_id
    FROM enrollments
    WHERE course_id IN (
        SELECT course_id
        FROM courses
        WHERE course_code LIKE 'CS%'
    )
);

-- Find departments with NO instructors
SELECT dept_name
FROM departments
WHERE dept_id NOT IN (
    SELECT DISTINCT dept_id
    FROM instructors
    WHERE dept_id IS NOT NULL
);

-- Be careful with NOT IN and NULL values!
-- If the subquery returns NULL, NOT IN returns empty results.
-- Safer: use NOT EXISTS or add WHERE dept_id IS NOT NULL

=============================================================================
 SUBQUERY WITH EXISTS / NOT EXISTS
=============================================================================
 EXISTS returns TRUE if the subquery returns at least one row.
 Often faster than IN for large datasets.

-- Find departments that have at least one course
SELECT dept_name
FROM departments d
WHERE EXISTS (
    SELECT 1
    FROM courses c
    WHERE c.dept_id = d.dept_id
);

-- Find students who have at least one enrollment
SELECT first_name, last_name
FROM students s
WHERE EXISTS (
    SELECT 1
    FROM enrollments e
    WHERE e.student_id = s.student_id
);

-- Find students with NO enrollments
SELECT first_name, last_name
FROM students s
WHERE NOT EXISTS (
    SELECT 1
    FROM enrollments e
    WHERE e.student_id = s.student_id
);

-- EXISTS with correlated subquery (references outer query)
-- Find instructors who teach more than 1 course
SELECT first_name, last_name
FROM instructors i
WHERE (
    SELECT COUNT(*)
    FROM courses c
    WHERE c.instructor_id = i.instructor_id
) > 1;

=============================================================================
 SUBQUERY IN SELECT
=============================================================================
 Subqueries can return a single value used as a column.

-- Show each student's GPA compared to the average
SELECT
    first_name,
    last_name,
    gpa,
    (SELECT ROUND(AVG(gpa), 2) FROM students) AS avg_gpa,
    ROUND(gpa - (SELECT AVG(gpa) FROM students), 2) AS gpa_diff
FROM students;

-- Count of enrollments next to each student
SELECT
    first_name,
    last_name,
    (SELECT COUNT(*)
     FROM enrollments e
     WHERE e.student_id = s.student_id) AS enrollment_count
FROM students s;

-- Same result with a LEFT JOIN, but subquery is sometimes cleaner
SELECT
    s.first_name,
    s.last_name,
    COUNT(e.enrollment_id) AS enrollment_count
FROM students s
LEFT JOIN enrollments e ON s.student_id = e.student_id
GROUP BY s.student_id;

=============================================================================
 SUBQUERY IN FROM (DERIVED TABLES)
=============================================================================
 The subquery acts as a temporary table that the outer query can use.

-- Find departments with above-average budgets
SELECT dept_name, budget
FROM (
    SELECT dept_name, budget
    FROM departments
) AS dept_data
WHERE budget > (SELECT AVG(budget) FROM departments);

-- More practical: aggregate then filter
SELECT major, avg_gpa
FROM (
    SELECT major, ROUND(AVG(gpa), 2) AS avg_gpa
    FROM students
    GROUP BY major
) AS major_stats
WHERE avg_gpa > 3.5;

-- Find top students per department
SELECT *
FROM (
    SELECT
        first_name,
        last_name,
        major,
        gpa,
        ROW_NUMBER() OVER (PARTITION BY major ORDER BY gpa DESC) AS rank_in_major
    FROM students
) AS ranked
WHERE rank_in_major = 1;

=============================================================================
 COMPARISON OPERATORS WITH SUBQUERIES
=============================================================================
   =, >, <, >=, <=    Used when subquery returns ONE value
   IN                 Used when subquery returns multiple values
   ANY / ALL          Used with comparisons against multiple values

-- ANY: true if condition is true for ANY of the subquery results
-- Find students with GPA higher than ANY Physics student
SELECT first_name, last_name, gpa, major
FROM students
WHERE gpa > ANY (
    SELECT gpa
    FROM students
    WHERE major = 'Physics'
);

-- ALL: true if condition is true for ALL of the subquery results
-- Find students with GPA higher than ALL Physics students
SELECT first_name, last_name, gpa, major
FROM students
WHERE gpa > ALL (
    SELECT gpa
    FROM students
    WHERE major = 'Physics'
);

=============================================================================
 SUBQUERY VS JOIN - WHEN TO USE WHAT
=============================================================================
 Use JOIN when:
   - You need columns from multiple tables in the final result
   - You're combining related data

 Use Subquery when:
   - You need to compare a value against an aggregate (AVG, MAX, etc.)
   - You need to check existence (EXISTS/NOT EXISTS)
   - You want a scalar value as a column (in SELECT)
   - You need a derived table (in FROM)

=============================================================================
 PRACTICE QUERIES
=============================================================================

-- 1. Find courses with credits above the average credits
-- 2. Find students enrolled in 'Database Systems' (CS301)
-- 3. Show each student with their GPA and how far from the max GPA
-- 4. Find departments with more than 1 course
-- 5. Find instructors who earn more than the average salary
-- 6. Show student count per department using a subquery
