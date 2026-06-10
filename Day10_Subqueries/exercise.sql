=============================================================================
 DAY 10: EXERCISE - SUBQUERIES
=============================================================================

USE university;

=============================================================================
 EXERCISE 1: SUBQUERY IN WHERE
=============================================================================

-- Q1: Find courses with more credits than the average credits
--     Display: course_code, course_name, credits



-- Q2: Find students whose GPA is higher than the average GPA
--     of Computer Science students
--     Display: first_name, last_name, major, gpa



-- Q3: Find courses taught by instructors who earn more than $90,000
--     (Use a subquery, not a JOIN)
--     Display: course_code, course_name



-- Q4: Find departments whose budget is less than the average budget
--     of all departments
--     Display: dept_name, budget



=============================================================================
 EXERCISE 2: IN / NOT IN
=============================================================================

-- Q5: Find students enrolled in CS courses (course_code starting with 'CS')
--     Use nested IN subqueries
--     Display: first_name, last_name



-- Q6: Find departments that have NO instructors
--     Display: dept_name



-- Q7: Find courses that have NO enrollments
--     Display: course_code, course_name



-- Q8: Find students who are taking course_id 1 or course_id 3
--     Using a subquery with IN
--     Display: first_name, last_name



=============================================================================
 EXERCISE 3: EXISTS / NOT EXISTS
=============================================================================

-- Q9: Find departments that have at least one instructor
--     Use EXISTS
--     Display: dept_name



-- Q10: Find students who have NO enrollments
--      Use NOT EXISTS
--      Display: first_name, last_name



-- Q11: Find instructors who teach at least one course
--      Use EXISTS
--      Display: instructor full name



=============================================================================
 EXERCISE 4: SUBQUERY IN SELECT AND FROM
=============================================================================

-- Q12: Show each student with:
--      - Their GPA
--      - The average GPA (using subquery in SELECT)
--      - The difference from average
--      Display: first_name, last_name, gpa, avg_gpa, diff



-- Q13: Use a subquery in FROM to find majors
--      with an average GPA above 3.4
--      Display: major, avg_gpa



-- Q14: Find students who have a higher GPA than
--      the average GPA of their own major
--      (Correlated subquery - hint: compare subquery WHERE
--       to outer query's major)
--      Display: first_name, last_name, major, gpa



-- Q15: Show the course(s) with the highest number of enrollments
--      Display: course_code, course_name, enrollment_count
--      (Use a subquery to find the max count)
