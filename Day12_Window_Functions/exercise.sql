=============================================================================
 DAY 12: EXERCISE - WINDOW FUNCTIONS
=============================================================================

USE university;

=============================================================================
 EXERCISE 1: ROW_NUMBER & RANKING
=============================================================================

-- Q1: Rank all students by GPA descending using ROW_NUMBER
--     Display: rank, first_name, last_name, gpa



-- Q2: Show ROW_NUMBER, RANK, and DENSE_RANK for students
--     ordered by GPA descending
--     Display: first_name, last_name, gpa, row_num, rank, dense_rank



-- Q3: Assign row numbers to instructors by salary (highest first)
--     Display: rank, first_name, last_name, salary



-- Q4: Find the top 2 highest-GPA students per major
--     Display: major, first_name, last_name, gpa, rank_in_major



=============================================================================
 EXERCISE 2: PARTITION BY
=============================================================================

-- Q5: Show each student with their GPA and the average GPA of their major
--     Display: first_name, last_name, major, gpa, major_avg_gpa



-- Q6: Show each instructor with their salary and the average salary
--     of their department
--     Display: first_name, last_name, dept_name, salary, dept_avg_salary



-- Q7: Count enrollments per course, shown next to each enrollment row
--     Display: student_name, course_code, grade, total_enrollments



=============================================================================
 EXERCISE 3: LAG & LEAD
=============================================================================

-- Q8: Show students ordered by GPA, with the previous student's GPA
--     Display: first_name, last_name, gpa, prev_gpa



-- Q9: Show instructors ordered by hire_date, with the next hire_date
--     Display: first_name, last_name, hire_date, next_hire_date



-- Q10: Show the salary difference between each instructor and the
--      next higher-paid instructor in the same department
--      Display: dept_name, instructor, salary, next_salary, difference



=============================================================================
 EXERCISE 4: RUNNING TOTALS & WINDOW AGGREGATES
=============================================================================

-- Q11: Show a running total of instructor salaries
--      ordered by salary (lowest first)
--      Display: first_name, last_name, salary, running_total



-- Q12: Show running total of salaries per department
--      Display: dept_name, instructor, salary, dept_running_total



-- Q13: Show each student's GPA with:
--      - Their major's average GPA
--      - Their rank within their major
--      - Running average of GPA (order by GPA desc, ROWS 2 PRECEDING)



-- Q14: Show each grade with:
--      - The average grade for that course
--      - How far the student's grade is from the course average
--      Display: student, course, grade, course_avg, diff_from_avg



=============================================================================
 EXERCISE 5: NTILE & PRACTICAL ANALYSIS
=============================================================================

-- Q15: Divide students into 4 quartiles by GPA
--      Display: first_name, last_name, gpa, quartile



-- Q16: Find the highest-paid instructor in each department
--      Display: dept_name, instructor, salary
--      (Hint: use ROW_NUMBER in a subquery)



-- Q17: For each enrollment, show the percentage of the student's
--      total grade points contributed by that course
--      Display: student, course_code, grade, student_total_grade, percentage
--      (Hint: SUM(grade) OVER (PARTITION BY student_id))
