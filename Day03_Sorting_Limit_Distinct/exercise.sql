=============================================================================
 DAY 3: EXERCISE - SORTING, LIMIT & DISTINCT
=============================================================================

USE university;

=============================================================================
 EXERCISE 1: ORDER BY
=============================================================================

-- Q1: List all courses sorted by credits (highest first)
--     Show course_code, course_name, credits



-- Q2: List all students sorted by last_name A-Z, then first_name A-Z
--     Show first_name, last_name, major



-- Q3: List instructors sorted by hire_date (oldest first)
--     Show first_name, last_name, hire_date



=============================================================================
 EXERCISE 2: LIMIT & OFFSET
=============================================================================

-- Q4: Show the top 3 students with the highest GPA
--     Show first_name, last_name, gpa



-- Q5: Show the 4th to 6th highest GPA students (skip 3, show 3)



-- Q6: Show the 5 most recently enrolled students
--     Show first_name, last_name, enrollment_date



=============================================================================
 EXERCISE 3: DISTINCT
=============================================================================

-- Q7: List all unique buildings where departments are located
--     Hint: buildings are in the departments table



-- Q8: List all unique semesters from the courses table



-- Q9: Count how many unique majors exist among students



=============================================================================
 EXERCISE 4: COMBINING CONCEPTS
=============================================================================

-- Q10: Show the 3 most recent students who enrolled (newest first)
--      Show first_name, last_name, enrollment_date



-- Q11: List all unique dept_id values from the instructors table,
--      sorted ascending



-- Q12: Find the 5 courses with the highest max_capacity,
--      show course_code, course_name, max_capacity
