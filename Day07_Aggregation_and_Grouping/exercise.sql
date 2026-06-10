=============================================================================
 DAY 7: EXERCISE - AGGREGATION & GROUP BY
=============================================================================

USE university;

=============================================================================
 EXERCISE 1: BASIC AGGREGATES
=============================================================================

-- Q1: How many total instructors are there?



-- Q2: What is the total budget across all departments?



-- Q3: What is the average GPA of all students?
--     Round to 2 decimal places



-- Q4: What is the highest and lowest salary among instructors?



-- Q5: How many enrollments have a grade of 90 or higher?



=============================================================================
 EXERCISE 2: GROUP BY
=============================================================================

-- Q6: Count how many students are in each major
--     Show major and student_count



-- Q7: Find the average GPA per department (use department names via JOIN)
--     Show dept_name and avg_gpa (rounded to 2 decimals)



-- Q8: Count how many courses each instructor teaches
--     Show instructor full name and course_count



-- Q9: Find the total credits offered by each department
--     Show dept_name and total_credits



-- Q10: Count the number of enrollments per course
--      Show course_code, course_name, enrollment_count



=============================================================================
 EXERCISE 3: HAVING
=============================================================================

-- Q11: Find majors that have at least 2 students
--      Show major and student_count



-- Q12: Find departments where the average instructor salary exceeds $85,000
--      Show dept_name and avg_salary



-- Q13: Find courses that have at least 2 enrollments
--      Show course_code, course_name, enrollment_count



-- Q14: Find instructors who teach more than 1 course
--      Show instructor full name and course_count



=============================================================================
 EXERCISE 4: COMBINED ANALYSIS
=============================================================================

-- Q15: For each major, find:
--      - Number of students
--      - Average GPA (rounded to 2 decimals)
--      - Minimum GPA
--      - Maximum GPA
--      Sort by average GPA descending
--      Only show majors with at least 1 student



-- Q16: Find the total salary cost per department
--      Only show departments where total salary > $150,000
--      Show dept_name and total_salary



-- Q17: For each semester, find how many courses are offered
--      and the average max_capacity
--      Sort by semester



-- Q18: Find the average grade per course
--      Show course_code, course_name, avg_grade (rounded to 2)
--      Only show courses with an average grade above 70
--      Sort by avg_grade descending
