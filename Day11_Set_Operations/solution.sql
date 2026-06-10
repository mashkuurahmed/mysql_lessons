=============================================================================
 DAY 11: SOLUTIONS
=============================================================================

USE university;

=============================================================================
 EXERCISE 1: UNION
=============================================================================

-- Q1: All unique first names with type
SELECT first_name, 'Student' AS type
FROM students
UNION
SELECT first_name, 'Instructor' AS type
FROM instructors;

-- Q2: Last names from CS and Math (UNION ALL with duplicates)
SELECT last_name AS cs_students
FROM students
WHERE major = 'Computer Science'
UNION ALL
SELECT last_name AS math_students
FROM students
WHERE major = 'Mathematics';

-- Q3: Combined directory
SELECT first_name, last_name, email, 'Student' AS role
FROM students
UNION
SELECT first_name, last_name, email, 'Instructor' AS role
FROM instructors
ORDER BY last_name;

=============================================================================
 EXERCISE 2: IN OPERATOR
=============================================================================

-- Q4: Students in Science majors
SELECT first_name, last_name, major
FROM students
WHERE major IN ('Computer Science', 'Mathematics', 'Physics');

-- Q5: Courses with specific IDs
SELECT course_code, course_name
FROM courses
WHERE course_id IN (1, 3, 5, 7, 9);

-- Q6: Students NOT in History or English
SELECT first_name, last_name, major
FROM students
WHERE major NOT IN ('History', 'English Literature');

=============================================================================
 EXERCISE 3: BETWEEN
=============================================================================

-- Q7: GPA between 3.0 and 3.7
SELECT first_name, last_name, gpa
FROM students
WHERE gpa BETWEEN 3.0 AND 3.7;

-- Q8: Instructors hired 2014-2018
SELECT first_name, last_name, hire_date
FROM instructors
WHERE hire_date BETWEEN '2014-01-01' AND '2018-12-31';

-- Q9: Courses with 3-4 credits
SELECT course_code, course_name, credits
FROM courses
WHERE credits BETWEEN 3 AND 4;

-- Q10: Students enrolled between specific dates
SELECT first_name, last_name, enrollment_date
FROM students
WHERE enrollment_date BETWEEN '2022-09-01' AND '2023-01-15';

=============================================================================
 EXERCISE 4: LIKE & NULL
=============================================================================

-- Q11: First name starts with A, B, or C
SELECT first_name, last_name
FROM students
WHERE first_name LIKE 'A%'
   OR first_name LIKE 'B%'
   OR first_name LIKE 'C%';

-- Q12: Email contains 'love' or 'tur'
SELECT first_name, last_name, email
FROM instructors
WHERE email LIKE '%love%'
   OR email LIKE '%tur%';

-- Q13: Last name exactly 5 letters
SELECT first_name, last_name
FROM students
WHERE last_name LIKE '_____';

-- Q14: Courses with no instructor
SELECT course_code, course_name
FROM courses
WHERE instructor_id IS NULL;

-- Q15: Students with phone numbers
SELECT first_name, last_name, phone
FROM students
WHERE phone IS NOT NULL;

=============================================================================
 EXERCISE 5: COMBINED CHALLENGES
=============================================================================

-- Q16: CS students with high GPA, last name A-M
SELECT first_name, last_name, gpa
FROM students
WHERE major = 'Computer Science'
  AND gpa BETWEEN 3.0 AND 4.0
  AND last_name BETWEEN 'A' AND 'M%'
ORDER BY gpa DESC;

-- Q17: All unique buildings
SELECT building AS location FROM departments
WHERE building IS NOT NULL
UNION
SELECT 'campus_main' AS location;

-- Q18: Specific instructors filter
SELECT first_name, last_name, hire_date, salary
FROM instructors
WHERE hire_date BETWEEN '2015-01-01' AND '2020-12-31'
  AND salary > 80000
  AND (first_name LIKE 'A%' OR first_name LIKE 'C%' OR first_name LIKE 'D%')
ORDER BY salary DESC;
