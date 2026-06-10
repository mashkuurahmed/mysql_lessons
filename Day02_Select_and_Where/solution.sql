=============================================================================
 DAY 2: SOLUTIONS
=============================================================================

=============================================================================
 EXERCISE 1: BASIC WHERE
=============================================================================

-- Q1: Find all students with a GPA greater than 3.5
SELECT first_name, last_name, gpa
FROM students
WHERE gpa > 3.5;

-- Q2: Find all courses that have exactly 4 credits
SELECT course_code, course_name, credits
FROM courses
WHERE credits = 4;

-- Q3: Find instructors with a salary higher than 90,000
SELECT first_name, last_name, salary
FROM instructors
WHERE salary > 90000;

=============================================================================
 EXERCISE 2: COMPARISON OPERATORS
=============================================================================

-- Q4: Find students who earned 40 or fewer credits
SELECT first_name, last_name, credits_earned
FROM students
WHERE credits_earned <= 40;

-- Q5: Find courses with course_code starting with 'CS' (exact match)
SELECT course_code, course_name
FROM courses
WHERE course_code = 'CS101'
   OR course_code = 'CS201'
   OR course_code = 'CS301';

-- Q6: Find students who are NOT enrolled as 'Computer Science' majors
SELECT first_name, last_name, major
FROM students
WHERE major <> 'Computer Science';
