=============================================================================
 DAY 6: SOLUTIONS
=============================================================================

USE university;

=============================================================================
 EXERCISE 1: STRING FUNCTIONS
=============================================================================

-- Q1: Show student names as "LASTNAME, Firstname"
SELECT
    CONCAT(UPPER(last_name), ', ', first_name) AS formatted_name
FROM students;

-- Q2: Extract domain from instructor emails
SELECT
    email,
    SUBSTRING(email, INSTR(email, '@') + 1) AS domain
FROM instructors;

-- Q3: First 3 characters of course_code
SELECT
    LEFT(course_code, 3) AS dept_prefix,
    course_name
FROM courses;

-- Q4: Create username (first initial + last name lowercase)
SELECT
    CONCAT(LOWER(LEFT(first_name, 1)), LOWER(last_name)) AS username
FROM students;

=============================================================================
 EXERCISE 2: DATE FUNCTIONS
=============================================================================

-- Q5: Instructor hiring details
SELECT
    CONCAT(first_name, ' ', last_name) AS full_name,
    hire_date,
    YEAR(hire_date) AS year_hired,
    MONTH(hire_date) AS month_hired,
    DATEDIFF(CURDATE(), hire_date) AS days_since_hired
FROM instructors;

-- Q6: Students enrolled in 2023
SELECT first_name, last_name, enrollment_date
FROM students
WHERE YEAR(enrollment_date) = 2023;

-- Q7: Years since enrollment
SELECT
    first_name,
    enrollment_date,
    TIMESTAMPDIFF(YEAR, enrollment_date, CURDATE()) AS years_since
FROM students;

-- Q8: Formatted enrollment date
SELECT
    first_name,
    DATE_FORMAT(enrollment_date, '%b %e, %Y') AS formatted_enrollment
FROM students;

=============================================================================
 EXERCISE 3: MATH FUNCTIONS
=============================================================================

-- Q9: Salary rounding
SELECT
    salary,
    ROUND(salary, -3) AS rounded_to_thousand,
    ROUND(salary / 1000, 1) AS salary_in_thousands
FROM instructors;

-- Q10: GPA rounding and bounds
SELECT
    gpa,
    ROUND(gpa, 1) AS gpa_rounded,
    CEIL(gpa) AS gpa_ceil,
    FLOOR(gpa) AS gpa_floor
FROM students;

-- Q11: Calculate 15% bonus
SELECT
    first_name,
    salary,
    ROUND(salary * 0.15, 2) AS bonus
FROM instructors;

=============================================================================
 EXERCISE 4: COMBINED CHALLENGES
=============================================================================

-- Q12: Directory entry
SELECT
    CONCAT(last_name, ', ', first_name, ' (Email: ', email, ')') AS directory_entry
FROM students;

-- Q13: Instructors hired in 2015 or later
SELECT
    CONCAT(first_name, ' ', last_name) AS full_name,
    hire_date,
    TIMESTAMPDIFF(YEAR, hire_date, CURDATE()) AS years_employed
FROM instructors
WHERE YEAR(hire_date) >= 2015
ORDER BY hire_date DESC;

-- Q14: GPA status categories using CASE
SELECT
    first_name,
    last_name,
    gpa,
    CASE
        WHEN gpa >= 3.5 THEN 'Excellent'
        WHEN gpa >= 3.0 THEN 'Good'
        WHEN gpa >= 2.5 THEN 'Average'
        ELSE 'Needs Improvement'
    END AS status
FROM students;

-- Q15: Randomly select 3 courses
SELECT course_code, course_name
FROM courses
ORDER BY RAND()
LIMIT 3;
