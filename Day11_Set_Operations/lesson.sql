=============================================================================
 DAY 11: SET OPERATIONS & ADVANCED FILTERING
=============================================================================
 Set operations combine results from multiple SELECT queries.
 Advanced filtering operators make WHERE clauses more powerful.

USE university;

=============================================================================
 UNION & UNION ALL
=============================================================================
 UNION combines results from two queries, removing duplicates.
 UNION ALL keeps duplicates (faster).

-- UNION: List all unique names from both students and instructors
SELECT first_name, last_name, 'Student' AS role
FROM students
UNION
SELECT first_name, last_name, 'Instructor' AS role
FROM instructors
ORDER BY last_name;

-- UNION ALL: includes duplicates (faster, no dedup check)
SELECT first_name, last_name
FROM students
WHERE major = 'Computer Science'
UNION ALL
SELECT first_name, last_name
FROM students
WHERE major = 'Mathematics'
ORDER BY last_name;

-- Requirements for UNION:
-- 1. Same number of columns in both SELECTs
-- 2. Compatible data types
-- 3. Column names come from the first SELECT

-- Practical: List all people who can access a building
SELECT first_name, last_name, 'Instructor' AS type, dept_id
FROM instructors
WHERE dept_id = 1
UNION
SELECT first_name, last_name, 'Student' AS type, dept_id
FROM students
WHERE dept_id = 1
ORDER BY type, last_name;

=============================================================================
 INTERSECT (MySQL 8.0.31+)
=============================================================================
 INTERSECT returns rows that appear in BOTH queries.

-- Students who are also... well, this doesn't apply here.
-- But INTERSECT is useful for finding common records.

-- Simulating INTERSECT with IN (for older MySQL)
SELECT student_id, first_name, last_name
FROM students
WHERE student_id IN (
    SELECT student_id
    FROM enrollments
    WHERE course_id = 1
)
AND student_id IN (
    SELECT student_id
    FROM enrollments
    WHERE course_id = 2
);

-- Same with INTERSECT (MySQL 8.0.31+)
SELECT student_id
FROM enrollments
WHERE course_id = 1
INTERSECT
SELECT student_id
FROM enrollments
WHERE course_id = 2;

=============================================================================
 EXCEPT / MINUS (MySQL 8.0.31+)
=============================================================================
 EXCEPT returns rows from the first query that are NOT in the second.

-- Students not enrolled in any CS course
SELECT student_id
FROM students
EXCEPT
SELECT DISTINCT student_id
FROM enrollments e
JOIN courses c ON e.course_id = c.course_id
WHERE c.course_code LIKE 'CS%';

-- Simulating EXCEPT with NOT IN
SELECT student_id
FROM students
WHERE student_id NOT IN (
    SELECT DISTINCT student_id
    FROM enrollments e
    JOIN courses c ON e.course_id = c.course_id
    WHERE c.course_code LIKE 'CS%'
    AND student_id IS NOT NULL
);

=============================================================================
 IN OPERATOR - CHECK MULTIPLE VALUES
=============================================================================

-- Students in specific majors
SELECT first_name, last_name, major
FROM students
WHERE major IN ('Computer Science', 'Mathematics', 'Physics');

-- Same without IN (more verbose)
SELECT first_name, last_name, major
FROM students
WHERE major = 'Computer Science'
   OR major = 'Mathematics'
   OR major = 'Physics';

-- NOT IN - exclude values
SELECT first_name, last_name, major
FROM students
WHERE major NOT IN ('History', 'English Literature');

-- IN with subquery (common pattern)
SELECT first_name, last_name
FROM students
WHERE student_id IN (
    SELECT student_id
    FROM enrollments
    WHERE grade > 90
);

=============================================================================
 BETWEEN - RANGE CHECKING
=============================================================================

-- Students with GPA between 3.0 and 3.5 (inclusive)
SELECT first_name, last_name, gpa
FROM students
WHERE gpa BETWEEN 3.0 AND 3.5;

-- Same without BETWEEN
SELECT first_name, last_name, gpa
FROM students
WHERE gpa >= 3.0 AND gpa <= 3.5;

-- Dates between a range
SELECT first_name, last_name, enrollment_date
FROM students
WHERE enrollment_date BETWEEN '2022-01-01' AND '2022-12-31';

-- NOT BETWEEN
SELECT course_code, course_name, credits
FROM courses
WHERE credits NOT BETWEEN 3 AND 4;

-- BETWEEN works with strings too (alphabetically)
SELECT first_name, last_name
FROM students
WHERE last_name BETWEEN 'A' AND 'F'
ORDER BY last_name;

=============================================================================
 LIKE - PATTERN MATCHING
=============================================================================
   %  = Any sequence of characters (including zero)
   _  = Exactly one character

-- Names starting with 'A'
SELECT first_name, last_name
FROM students
WHERE first_name LIKE 'A%';

-- Names ending with 'son'
SELECT first_name, last_name
FROM students
WHERE last_name LIKE '%son';

-- Names containing 'ar' anywhere
SELECT first_name, last_name
FROM students
WHERE last_name LIKE '%ar%';

-- Email domains (everything after @)
SELECT DISTINCT
    SUBSTRING(email, INSTR(email, '@') + 1) AS domain
FROM students
WHERE email LIKE '%@university.edu';

-- Exactly 4-letter first names
SELECT first_name
FROM students
WHERE first_name LIKE '____';  -- 4 underscores

-- Names starting with A, ending with e, 5 characters total
SELECT first_name
FROM students
WHERE first_name LIKE 'A___e';

-- NOT LIKE
SELECT first_name, last_name, email
FROM students
WHERE email NOT LIKE '%@university.edu';

=============================================================================
 IS NULL / IS NOT NULL
=============================================================================

-- Find students without a phone number
SELECT first_name, last_name
FROM students
WHERE phone IS NULL;

-- Find courses with an instructor assigned
SELECT course_code, course_name
FROM courses
WHERE instructor_id IS NOT NULL;

-- Warning: NULL comparisons
-- NULL = NULL is FALSE (not TRUE)
-- NULL <> NULL is FALSE
-- Use IS NULL or IS NOT NULL always

=============================================================================
 COMBINING ALL FILTERS
=============================================================================

-- Complex filter example
SELECT
    s.first_name,
    s.last_name,
    s.major,
    s.gpa,
    s.enrollment_date
FROM students s
WHERE s.major IN ('Computer Science', 'Mathematics', 'Biology')
  AND s.gpa BETWEEN 3.0 AND 4.0
  AND s.last_name LIKE 'A%'
  AND s.phone IS NOT NULL
  AND YEAR(s.enrollment_date) >= 2022
ORDER BY s.gpa DESC
LIMIT 10;

=============================================================================
 PRACTICE QUERIES
=============================================================================

-- 1. Use UNION to combine all emails from students and instructors
-- 2. Find students with GPA between 2.5 and 3.5
-- 3. Find courses with 'Intro' in the name
-- 4. Find instructors whose last name starts with 'C'
-- 5. Find students born in the year 2001 (date_of_birth BETWEEN)
-- 6. Use IN to find students in Computer Science or Mathematics
