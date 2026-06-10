=============================================================================
 DAY 6: EXERCISE - SQL FUNCTIONS
=============================================================================

USE university;

=============================================================================
 EXERCISE 1: STRING FUNCTIONS
=============================================================================

-- Q1: Show student names as "LASTNAME, Firstname"
--     (last name uppercase, comma, first name as-is)
--     Column alias: 'formatted_name'



-- Q2: Extract the domain part from instructor emails
--     (everything after the @ symbol)
--     Show email and domain columns



-- Q3: Show the first 3 characters of each course_code
--     and the full course_name
--     Column alias: 'dept_prefix'



-- Q4: Create a username for each student using
--     first initial + last name (lowercase), e.g., 'ajohnson'
--     Column alias: 'username'



=============================================================================
 EXERCISE 2: DATE FUNCTIONS
=============================================================================

-- Q5: Display the following for each instructor:
--     full_name, hire_date, year_hired, month_hired,
--     and days_since_hired (DATEDIFF from CURDATE())



-- Q6: Show students who enrolled in the year 2023
--     Display first_name, last_name, enrollment_date



-- Q7: Calculate how many years since each student enrolled
--     (use TIMESTAMPDIFF)
--     Show first_name, enrollment_date, years_since



-- Q8: Format enrollment_date as 'Mon DD, YYYY' (e.g., 'Jan 15, 2023')
--     Show first_name, formatted_enrollment



=============================================================================
 EXERCISE 3: MATH FUNCTIONS
=============================================================================

-- Q9: Display instructor salaries:
--     salary, salary rounded to nearest thousand, salary as thousands (salary/1000)



-- Q10: Show the GPA of each student rounded to 1 decimal place
--      Also show the ceiling and floor of the GPA



-- Q11: Calculate 15% of each instructor's salary as a 'bonus'
--      Show first_name, salary, bonus (rounded to 2 decimals)



=============================================================================
 EXERCISE 4: COMBINED CHALLENGES
=============================================================================

-- Q12: Create a student directory entry:
--      "Lastname, Firstname (Email: email)"
--      Column alias: 'directory_entry'



-- Q13: Find instructors hired in 2015 or later.
--      Show full name, hire date, and how many years they've worked here.
--      Sort by hire date (newest first)



-- Q14: Display student information:
--      first_name, last_name, gpa, and a 'status' column:
--      'Excellent' if gpa >= 3.5, 'Good' if gpa >= 3.0 and < 3.5,
--      'Average' if gpa >= 2.5 and < 3.0, 'Needs Improvement' otherwise
--      (Hint: use CASE, which we'll cover more later, or just try it!)



-- Q15: Randomly select 3 courses from the courses table
