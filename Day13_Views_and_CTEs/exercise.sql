=============================================================================
 DAY 13: EXERCISE - VIEWS & CTEs
=============================================================================

USE university;

=============================================================================
 EXERCISE 1: CREATING VIEWS
=============================================================================

-- Q1: Create a view called 'student_course_view' that shows:
--     student full name, course_code, course_name, grade
--     Join students, enrollments, and courses



-- Q2: Create a view called 'instructor_dept_view' that shows:
--     instructor full name, dept_name, salary
--     Include all instructors even if department is NULL



-- Q3: Create a view called 'course_popularity' that shows:
--     course_code, course_name, enrollment_count
--     Use a LEFT JOIN to include courses with 0 enrollments



-- Q4: Query the 'course_popularity' view to find courses
--     with fewer than 2 enrollments



=============================================================================
 EXERCISE 2: USING VIEWS
=============================================================================

-- Q5: Query 'student_course_view' to find all grades above 90
--     Sort by grade descending



-- Q6: Query 'instructor_dept_view' to find the highest-paid
--     instructor in each department



-- Q7: Drop the 'student_course_view' view



=============================================================================
 EXERCISE 3: CTEs
=============================================================================

-- Q8: Write a CTE called 'high_gpa' that finds students with GPA >= 3.7
--     Then select from it, ordering by GPA descending



-- Q9: Write a CTE called 'course_stats' that calculates per course:
--     course_code, course_name, avg_grade, min_grade, max_grade
--     Then select courses where avg_grade > 80



-- Q10: Use a CTE to find departments with above-average budgets
--      Show dept_name and budget



-- Q11: Multiple CTEs practice:
--      CTE1: 'active_students' - students with at least one enrollment
--      CTE2: 'active_cs' - Computer Science active_students
--      Final: SELECT from active_cs, show first_name, last_name, major



=============================================================================
 EXERCISE 4: ADVANCED CTEs
=============================================================================

-- Q12: Multi-step analysis with CTEs:
--      Step 1: Calculate each student's average grade (from enrollments)
--      Step 2: Find the overall average of those averages
--      Step 3: Show students above that overall average
--      (Use 2 CTEs)



-- Q13: Use a recursive CTE to generate:
--      All even numbers from 2 to 20



-- Q14: Use a recursive CTE to generate:
--      All months in the year 2025 as '2025-01-01', '2025-02-01', etc.
--      (Hint: use DATE_ADD with INTERVAL 1 MONTH)



-- Q15: Create a CTE that ranks students by GPA within their major,
--      then select the top 2 per major
--      Display: major, first_name, last_name, gpa, rank
