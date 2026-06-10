=============================================================================
 DAY 2: SELECT & WHERE - FILTERING DATA
=============================================================================

=============================================================================
 REVIEW: BASIC SELECT
=============================================================================

USE university;

-- Select all students
SELECT * FROM students;

-- Select specific columns
SELECT first_name, last_name, gpa FROM students;

=============================================================================
 THE WHERE CLAUSE
=============================================================================
 WHERE filters rows based on conditions. Only rows that satisfy the
 condition are returned.

-- Find a student by name
SELECT * FROM students
WHERE first_name = 'Alice';

-- Find students with a GPA above 3.5
SELECT first_name, last_name, gpa
FROM students
WHERE gpa > 3.5;

=============================================================================
 COMPARISON OPERATORS
=============================================================================
   =    Equal to
   <>   Not equal to (also !=)
   >    Greater than
   <    Less than
   >=   Greater than or equal to
   <=   Less than or equal to

-- Students with GPA less than 3.0
SELECT first_name, last_name, gpa
FROM students
WHERE gpa < 3.0;

-- Students who are NOT Computer Science majors
SELECT first_name, last_name, major
FROM students
WHERE major <> 'Computer Science';

-- Courses with 4 or more credits
SELECT course_code, course_name, credits
FROM courses
WHERE credits >= 4;

=============================================================================
 TEXT AND STRING COMPARISONS
=============================================================================
 Strings must be wrapped in single quotes ' '

-- Students with a specific major
SELECT * FROM students
WHERE major = 'Biology';

-- Case-insensitive by default in MySQL
SELECT * FROM students
WHERE major = 'biology';   -- Same result

=============================================================================
 MULTIPLE CONDITIONS: AND / OR / NOT
=============================================================================

-- AND: Both conditions must be true
SELECT first_name, last_name, major, gpa
FROM students
WHERE major = 'Computer Science' AND gpa > 3.5;

-- OR: At least one condition must be true
SELECT first_name, last_name, major, dept_id
FROM students
WHERE major = 'Mathematics' OR major = 'Physics';

-- NOT: Negates a condition
SELECT * FROM students
WHERE NOT major = 'Computer Science';

-- Mixing AND and OR (use parentheses for clarity)
SELECT * FROM students
WHERE (major = 'Computer Science' OR major = 'Mathematics')
  AND gpa >= 3.5;

=============================================================================
 COLUMN ALIASES (AS)
=============================================================================
 Use AS to give a column a temporary name in the output.

SELECT first_name AS 'First Name',
       last_name  AS 'Last Name',
       gpa        AS 'Grade Point Average'
FROM students;

-- AS is optional (you can omit it)
SELECT first_name 'First Name', last_name 'Last Name'
FROM students;

=============================================================================
 PRACTICE QUERIES
=============================================================================

-- 1. Find all courses with exactly 3 credits
-- 2. Find students with GPA of 3.0 or higher
-- 3. Find instructors hired after January 1, 2015
-- 4. Find all Biology and Chemistry majors
-- 5. Find Computer Science students with GPA less than 3.0
-- 6. Find courses that are NOT 4 credits
