=============================================================================
 DAY 12: WINDOW FUNCTIONS
=============================================================================
 Window functions perform calculations across a set of rows related to
 the current row, WITHOUT collapsing them like GROUP BY does.

USE university;

=============================================================================
 WHY WINDOW FUNCTIONS?
=============================================================================
 GROUP BY collapses rows (one row per group).
 Window functions keep all rows AND add aggregated info.

-- GROUP BY: collapses to 1 row per major
SELECT major, AVG(gpa) AS avg_gpa
FROM students
GROUP BY major;

-- Window function: shows every student + their major's average
SELECT
    first_name,
    last_name,
    major,
    gpa,
    AVG(gpa) OVER (PARTITION BY major) AS major_avg_gpa
FROM students;

=============================================================================
 SYNTAX
=============================================================================
   function_name() OVER (
       PARTITION BY column   -- like GROUP BY for the window
       ORDER BY column       -- ordering within each partition
       frame_specification   -- which rows to include (advanced)
   )

=============================================================================
 ROW_NUMBER() - ASSIGN A UNIQUE NUMBER TO EACH ROW
=============================================================================

-- Number all students (order by GPA descending)
SELECT
    ROW_NUMBER() OVER (ORDER BY gpa DESC) AS rank,
    first_name,
    last_name,
    gpa
FROM students;

-- Number students within each major (partition by major)
SELECT
    first_name,
    last_name,
    major,
    gpa,
    ROW_NUMBER() OVER (PARTITION BY major ORDER BY gpa DESC) AS rank_in_major
FROM students;

-- Find the top student in each major
SELECT * FROM (
    SELECT
        first_name,
        last_name,
        major,
        gpa,
        ROW_NUMBER() OVER (PARTITION BY major ORDER BY gpa DESC) AS rn
    FROM students
) AS ranked
WHERE rn = 1;

=============================================================================
 RANK() & DENSE_RANK()
=============================================================================
 RANK() = same rank for ties, then skips numbers (1,1,3,4)
 DENSE_RANK() = same rank for ties, no skipping (1,1,2,3)

SELECT
    first_name,
    last_name,
    major,
    gpa,
    ROW_NUMBER() OVER (ORDER BY gpa DESC) AS row_num,
    RANK()       OVER (ORDER BY gpa DESC) AS rank,
    DENSE_RANK() OVER (ORDER BY gpa DESC) AS dense_rank
FROM students;

-- Top 3 students per major using DENSE_RANK (includes ties)
SELECT * FROM (
    SELECT
        first_name,
        last_name,
        major,
        gpa,
        DENSE_RANK() OVER (PARTITION BY major ORDER BY gpa DESC) AS dr
    FROM students
) AS ranked
WHERE dr <= 3;

=============================================================================
 NTILE() - BUCKET ROWS INTO GROUPS
=============================================================================

-- Divide students into 4 quartiles by GPA
SELECT
    first_name,
    last_name,
    gpa,
    NTILE(4) OVER (ORDER BY gpa DESC) AS quartile
FROM students;

-- Divide into 5 groups (quintiles)
SELECT
    first_name,
    last_name,
    gpa,
    NTILE(5) OVER (ORDER BY gpa) AS quintile
FROM students;

=============================================================================
 LAG() & LEAD() - ACCESS PREVIOUS/NEXT ROWS
=============================================================================

-- LAG: get the previous row's value
-- Show each student's GPA and the next highest GPA
SELECT
    first_name,
    last_name,
    gpa,
    LAG(gpa) OVER (ORDER BY gpa DESC) AS prev_gpa,
    LEAD(gpa) OVER (ORDER BY gpa DESC) AS next_gpa
FROM students;

-- Practical: Show salary differences between instructors
SELECT
    first_name,
    last_name,
    salary,
    LAG(salary) OVER (ORDER BY salary DESC) AS prev_salary,
    salary - LAG(salary) OVER (ORDER BY salary DESC) AS diff_from_prev
FROM instructors;

-- LAG with PARTITION BY: compare within department
SELECT
    d.dept_name,
    i.first_name,
    i.last_name,
    i.salary,
    LAG(i.salary) OVER (PARTITION BY i.dept_id ORDER BY i.salary DESC) AS prev_dept_salary
FROM instructors i
JOIN departments d ON i.dept_id = d.dept_id;

=============================================================================
 SUM / AVG / MIN / MAX AS WINDOW FUNCTIONS
=============================================================================

-- Running total of salaries (ordered by salary)
SELECT
    first_name,
    last_name,
    salary,
    SUM(salary) OVER (ORDER BY salary) AS running_total
FROM instructors;

-- Running total by department
SELECT
    d.dept_name,
    i.first_name,
    i.last_name,
    i.salary,
    SUM(i.salary) OVER (PARTITION BY i.dept_id ORDER BY i.salary) AS dept_running_total,
    AVG(i.salary) OVER (PARTITION BY i.dept_id) AS dept_avg
FROM instructors i
JOIN departments d ON i.dept_id = d.dept_id;

-- Moving average: average of current + previous 2 rows
SELECT
    first_name,
    last_name,
    gpa,
    AVG(gpa) OVER (ORDER BY gpa DESC ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) AS moving_avg_3
FROM students;

-- Running total of enrollments per course
SELECT
    c.course_code,
    c.course_name,
    e.grade,
    COUNT(*) OVER (PARTITION BY c.course_id) AS total_enrollments,
    AVG(e.grade) OVER (PARTITION BY c.course_id) AS course_avg
FROM courses c
JOIN enrollments e ON c.course_id = e.course_id;

=============================================================================
 FIRST_VALUE() & LAST_VALUE()
=============================================================================

-- First and last value within each partition
SELECT
    major,
    first_name,
    last_name,
    gpa,
    FIRST_VALUE(gpa) OVER (PARTITION BY major ORDER BY gpa DESC) AS highest_in_major,
    LAST_VALUE(gpa) OVER (PARTITION BY major ORDER BY gpa DESC
        ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS lowest_in_major
FROM students;

=============================================================================
 PRACTICE WITH DATA ANALYSIS
=============================================================================

-- Department salary analysis
SELECT
    d.dept_name,
    i.first_name,
    i.last_name,
    i.salary,
    ROUND(AVG(i.salary) OVER (PARTITION BY i.dept_id), 2) AS dept_avg,
    ROUND(i.salary - AVG(i.salary) OVER (PARTITION BY i.dept_id), 2) AS diff_from_dept_avg,
    ROUND(i.salary / SUM(i.salary) OVER (PARTITION BY i.dept_id) * 100, 1) AS pct_of_dept_total
FROM instructors i
JOIN departments d ON i.dept_id = d.dept_id
ORDER BY d.dept_name, i.salary DESC;

-- Student grade analysis
SELECT
    s.first_name,
    s.last_name,
    c.course_code,
    e.grade,
    AVG(e.grade) OVER (PARTITION BY s.student_id) AS student_avg,
    AVG(e.grade) OVER (PARTITION BY c.course_id) AS course_avg,
    e.grade - AVG(e.grade) OVER (PARTITION BY c.course_id) AS diff_from_course_avg
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN courses c ON e.course_id = c.course_id;

=============================================================================
 PRACTICE QUERIES
=============================================================================

-- 1. Rank all students by GPA using ROW_NUMBER, RANK, DENSE_RANK
-- 2. Find the top 2 students per major
-- 3. Show running total of instructor salaries by department
-- 4. Compare each instructor's salary to the department average
-- 5. Calculate the moving average GPA (3-row window)
-- 6. Use NTILE to divide students into 4 GPA groups
