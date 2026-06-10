=============================================================================
 DAY 6: SQL FUNCTIONS - STRING, DATE, MATH
=============================================================================
 Functions transform data. They can be used in SELECT, WHERE, ORDER BY, etc.

USE university;

=============================================================================
 STRING FUNCTIONS
=============================================================================

-- CONCAT: Join strings together
SELECT CONCAT(first_name, ' ', last_name) AS full_name
FROM students;

-- CONCAT_WS: Concat with separator
SELECT CONCAT_WS(', ', last_name, first_name) AS name_list
FROM students;

-- UPPER / LOWER: Change case
SELECT UPPER(first_name) AS first_name_upper, LOWER(last_name) AS last_name_lower
FROM students;

-- LENGTH: Number of characters (CHAR_LENGTH works with multi-byte)
SELECT first_name, LENGTH(first_name) AS name_length
FROM students;

-- SUBSTRING / SUBSTR: Extract part of a string
SELECT email, SUBSTRING(email, 1, 5) AS first_5_chars
FROM students;

-- SUBSTRING(string, start, length) - positions start at 1
SELECT email, SUBSTRING(email, 3, 4) AS chars_3_to_6
FROM students;

-- LEFT / RIGHT: Extract from left or right
SELECT first_name, LEFT(first_name, 3) AS first_3_letters
FROM students;

-- TRIM: Remove leading/trailing spaces
SELECT TRIM('  hello world  ') AS trimmed;

-- REPLACE: Replace substring
SELECT REPLACE(email, '@university.edu', '@uni.edu') AS new_email
FROM students;

-- INSTR: Position of substring (returns 0 if not found)
SELECT email, INSTR(email, '@') AS at_position
FROM students;

-- LOCATE: Like INSTR but with optional start position
SELECT email, LOCATE('.', email, INSTR(email, '@')) AS dot_after_at
FROM students;

-- Practical: Extract domain from email
SELECT DISTINCT
    email,
    SUBSTRING(email, INSTR(email, '@') + 1) AS domain
FROM students;

=============================================================================
 DATE FUNCTIONS
=============================================================================

-- NOW(): Current date and time
SELECT NOW() AS right_now;

-- CURDATE(): Current date
SELECT CURDATE() AS today;

-- CURTIME(): Current time
SELECT CURTIME() AS time_now;

-- YEAR / MONTH / DAY: Extract parts of a date
SELECT
    enrollment_date,
    YEAR(enrollment_date) AS year,
    MONTH(enrollment_date) AS month,
    DAY(enrollment_date) AS day,
    DAYNAME(enrollment_date) AS day_name,
    MONTHNAME(enrollment_date) AS month_name
FROM students;

-- DATE_FORMAT: Format dates beautifully
SELECT
    first_name,
    enrollment_date,
    DATE_FORMAT(enrollment_date, '%M %d, %Y') AS formatted_date,
    DATE_FORMAT(enrollment_date, '%W') AS day_of_week
FROM students;

-- Common DATE_FORMAT codes:
-- %Y = 2025, %y = 25
-- %m = 01-12, %c = 1-12 (no leading zero)
-- %d = 01-31, %e = 1-31
-- %M = January, %b = Jan
-- %W = Monday, %a = Mon
-- %H = 00-23, %h = 01-12, %i = minutes, %s = seconds
-- %p = AM/PM
-- %r = 12-hour time, %T = 24-hour time

-- DATEDIFF: Difference in days between two dates
SELECT
    first_name,
    enrollment_date,
    DATEDIFF(CURDATE(), enrollment_date) AS days_since_enrollment
FROM students;

-- DATE_ADD / DATE_SUB: Add/subtract intervals
SELECT
    enrollment_date,
    DATE_ADD(enrollment_date, INTERVAL 4 YEAR) AS expected_graduation,
    DATE_SUB(enrollment_date, INTERVAL 1 WEEK) AS orientation_date
FROM students;

-- TIMESTAMPDIFF: Difference in specified units
SELECT
    first_name,
    date_of_birth,
    TIMESTAMPDIFF(YEAR, date_of_birth, CURDATE()) AS age_in_years
FROM students
WHERE date_of_birth IS NOT NULL;

-- LAST_DAY: Last day of the month
SELECT LAST_DAY(CURDATE()) AS end_of_month;

-- EXTRACT: Get specific part
SELECT EXTRACT(YEAR FROM enrollment_date) AS enroll_year
FROM students;

=============================================================================
 MATH FUNCTIONS
=============================================================================

-- ROUND: Round to decimal places
SELECT
    gpa,
    ROUND(gpa, 1) AS rounded_1dp,
    ROUND(gpa, 0) AS rounded_to_int
FROM students;

-- CEIL / FLOOR: Round up / down
SELECT
    gpa,
    CEIL(gpa) AS ceil_value,
    FLOOR(gpa) AS floor_value
FROM students;

-- ABS: Absolute value
SELECT ABS(salary - 100000) AS diff_from_100k
FROM instructors;

-- POWER / SQRT: Exponentiation and square root
SELECT POWER(10, 2) AS ten_squared, SQRT(144) AS sqrt_144;

-- MOD: Remainder (modulo)
SELECT MOD(10, 3) AS remainder;

-- RAND: Random number (0 to 1)
SELECT RAND() AS random_num;

-- Random ordering
SELECT first_name, last_name
FROM students
ORDER BY RAND()
LIMIT 3;

-- GREATEST / LEAST: Find max/min among values
SELECT
    GREATEST(10, 25, 5, 30) AS max_val,
    LEAST(10, 25, 5, 30) AS min_val;

-- Practical: GPA analysis with bounds
SELECT
    first_name,
    gpa,
    GREATEST(gpa, 2.0) AS at_least_2,
    LEAST(gpa, 3.5) AS capped_at_35
FROM students;

=============================================================================
 COMBINING FUNCTIONS
=============================================================================

-- Create a formatted student report
SELECT
    CONCAT(UPPER(LEFT(first_name, 1)), '. ', last_name) AS short_name,
    CONCAT('$', FORMAT(salary, 2)) AS formatted_salary
FROM instructors;

-- Find students born in the 2000s who enrolled in 2022
SELECT
    CONCAT(first_name, ' ', last_name) AS student_name,
    DATE_FORMAT(date_of_birth, '%M %e, %Y') AS birth_date,
    YEAR(enrollment_date) AS enroll_year
FROM students
WHERE YEAR(date_of_birth) BETWEEN 2000 AND 2005
  AND YEAR(enrollment_date) = 2022;

=============================================================================
 PRACTICE QUERIES
=============================================================================

-- 1. Show student names as "LASTNAME, Firstname" (last name uppercase)
-- 2. Extract the domain part from instructor emails
-- 3. Show instructors hired in 2017
-- 4. Display student ages (based on date_of_birth vs CURDATE())
-- 5. Show course names and their length in characters
-- 6. Display GPA rounded to 1 decimal place with a random sort
