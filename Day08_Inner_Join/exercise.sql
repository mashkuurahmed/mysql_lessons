=============================================================================
 DAY 8: EXERCISE - INNER JOIN
=============================================================================

USE university;

=============================================================================
 EXERCISE 1: BASIC JOINS
=============================================================================

-- Q1: Show all students with their department names
--     Display: first_name, last_name, major, dept_name



-- Q2: Show all courses with their instructor names
--     Display: course_code, course_name, instructor full name



-- Q3: Show each enrollment with student name, course code, and grade
--     Display: student full name, course_code, grade



-- Q4: Show instructors with their department names
--     Display: instructor full name, dept_name, salary



=============================================================================
 EXERCISE 2: JOINS WITH AGGREGATION
=============================================================================

-- Q5: Find the average grade per department
--     Display: dept_name, avg_grade (rounded to 2 decimals)



-- Q6: List each student with the number of courses they're enrolled in
--     Display: student full name, course_count
--     Sort by course_count descending



-- Q7: Find the average GPA per department (include dept_name in result)
--     Display: dept_name, avg_gpa (rounded to 2 decimals)
--     Sort by avg_gpa descending



-- Q8: Count how many students each department has
--     Display: dept_name, student_count
--     Sort by student_count descending



=============================================================================
 EXERCISE 3: JOINS WITH FILTERS
=============================================================================

-- Q9: Show Computer Science students and their enrolled courses
--     Display: student full name, course_code, course_name, grade



-- Q10: Find courses taught by instructors hired after 2015
--      Display: course_code, course_name, instructor full name, hire_date
--      Sort by hire_date



-- Q11: Show enrollments with a grade of 90 or higher
--      Include student name, course code, and grade
--      Sort by grade descending



-- Q12: Show students who are taking courses outside their own department
--      Display: student name, student major, course_code, course_dept
--      Hint: compare s.dept_id with c.dept_id



=============================================================================
 EXERCISE 4: ADVANCED ANALYSIS
=============================================================================

-- Q13: Find the highest grade achieved in each course
--      Display: course_code, course_name, top_grade, student_name
--      (Hint: you may need a subquery or join with aggregation)



-- Q14: Show the top 5 students by average grade (among those with grades)
--      Display: student name, avg_grade, courses_taken



-- Q15: For each department, show the total number of courses taught
--      and the total number of instructors
--      Display: dept_name, course_count, instructor_count



-- Q16: Find which instructors teach courses in their own department
--      Display: instructor name, dept_name, course_code
