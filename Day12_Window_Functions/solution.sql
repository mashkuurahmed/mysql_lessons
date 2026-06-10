=============================================================================
 DAY 12: SOLUTIONS
=============================================================================

USE university;

=============================================================================
 EXERCISE 1: ROW_NUMBER & RANKING
=============================================================================

-- Q1: Rank students by GPA
SELECT
    ROW_NUMBER() OVER (ORDER BY gpa DESC) AS rank,
    first_name, last_name, gpa
FROM students;

-- Q2: Compare ranking functions
SELECT
    first_name, last_name, gpa,
    ROW_NUMBER() OVER (ORDER BY gpa DESC) AS row_num,
    RANK()       OVER (ORDER BY gpa DESC) AS rank,
    DENSE_RANK() OVER (ORDER BY gpa DESC) AS dense_rank
FROM students;

-- Q3: Rank instructors by salary
SELECT
    ROW_NUMBER() OVER (ORDER BY salary DESC) AS rank,
    first_name, last_name, salary
FROM instructors;

-- Q4: Top 2 per major
SELECT major, first_name, last_name, gpa, rank_in_major
FROM (
    SELECT
        major, first_name, last_name, gpa,
        ROW_NUMBER() OVER (PARTITION BY major ORDER BY gpa DESC) AS rank_in_major
    FROM students
) AS ranked
WHERE rank_in_major <= 2;

=============================================================================
 EXERCISE 2: PARTITION BY
=============================================================================

-- Q5: GPA vs major average
SELECT
    first_name, last_name, major, gpa,
    ROUND(AVG(gpa) OVER (PARTITION BY major), 2) AS major_avg_gpa
FROM students;

-- Q6: Salary vs department average
SELECT
    i.first_name, i.last_name, d.dept_name, i.salary,
    ROUND(AVG(i.salary) OVER (PARTITION BY i.dept_id), 2) AS dept_avg_salary
FROM instructors i
JOIN departments d ON i.dept_id = d.dept_id;

-- Q7: Enrollment counts per course
SELECT
    CONCAT(s.first_name, ' ', s.last_name) AS student,
    c.course_code, e.grade,
    COUNT(*) OVER (PARTITION BY c.course_id) AS total_enrollments
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN courses c ON e.course_id = c.course_id;

=============================================================================
 EXERCISE 3: LAG & LEAD
=============================================================================

-- Q8: Previous GPA
SELECT
    first_name, last_name, gpa,
    LAG(gpa) OVER (ORDER BY gpa DESC) AS prev_gpa
FROM students;

-- Q9: Next hire date
SELECT
    first_name, last_name, hire_date,
    LEAD(hire_date) OVER (ORDER BY hire_date) AS next_hire_date
FROM instructors;

-- Q10: Salary gap within department
SELECT
    d.dept_name,
    CONCAT(i.first_name, ' ', i.last_name) AS instructor,
    i.salary,
    LEAD(i.salary) OVER (PARTITION BY i.dept_id ORDER BY i.salary DESC) AS next_salary,
    i.salary - LEAD(i.salary) OVER (PARTITION BY i.dept_id ORDER BY i.salary DESC) AS difference
FROM instructors i
JOIN departments d ON i.dept_id = d.dept_id;

=============================================================================
 EXERCISE 4: RUNNING TOTALS & WINDOW AGGREGATES
=============================================================================

-- Q11: Running total of salaries (ascending)
SELECT
    first_name, last_name, salary,
    SUM(salary) OVER (ORDER BY salary) AS running_total
FROM instructors;

-- Q12: Running total per department
SELECT
    d.dept_name,
    CONCAT(i.first_name, ' ', i.last_name) AS instructor,
    i.salary,
    SUM(i.salary) OVER (PARTITION BY i.dept_id ORDER BY i.salary) AS dept_running_total
FROM instructors i
JOIN departments d ON i.dept_id = d.dept_id;

-- Q13: GPA with multiple window functions
SELECT
    first_name, last_name, major, gpa,
    ROUND(AVG(gpa) OVER (PARTITION BY major), 2) AS major_avg,
    ROW_NUMBER() OVER (PARTITION BY major ORDER BY gpa DESC) AS rank_in_major,
    ROUND(AVG(gpa) OVER (ORDER BY gpa DESC ROWS BETWEEN 2 PRECEDING AND CURRENT ROW), 2) AS moving_avg_3
FROM students;

-- Q14: Grade vs course average
SELECT
    CONCAT(s.first_name, ' ', s.last_name) AS student,
    c.course_code, e.grade,
    ROUND(AVG(e.grade) OVER (PARTITION BY c.course_id), 2) AS course_avg,
    ROUND(e.grade - AVG(e.grade) OVER (PARTITION BY c.course_id), 2) AS diff_from_avg
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN courses c ON e.course_id = c.course_id;

=============================================================================
 EXERCISE 5: NTILE & PRACTICAL ANALYSIS
=============================================================================

-- Q15: GPA quartiles
SELECT
    first_name, last_name, gpa,
    NTILE(4) OVER (ORDER BY gpa DESC) AS quartile
FROM students;

-- Q16: Highest paid per department
SELECT dept_name, instructor, salary
FROM (
    SELECT
        d.dept_name,
        CONCAT(i.first_name, ' ', i.last_name) AS instructor,
        i.salary,
        ROW_NUMBER() OVER (PARTITION BY i.dept_id ORDER BY i.salary DESC) AS rn
    FROM instructors i
    JOIN departments d ON i.dept_id = d.dept_id
) AS ranked
WHERE rn = 1;

-- Q17: Grade percentage of student total
SELECT
    CONCAT(s.first_name, ' ', s.last_name) AS student,
    c.course_code, e.grade,
    SUM(e.grade) OVER (PARTITION BY s.student_id) AS student_total_grade,
    ROUND(e.grade / SUM(e.grade) OVER (PARTITION BY s.student_id) * 100, 1) AS percentage
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN courses c ON e.course_id = c.course_id;
