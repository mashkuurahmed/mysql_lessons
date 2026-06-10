=============================================================================
 DAY 13: SOLUTIONS
=============================================================================

USE university;

=============================================================================
 EXERCISE 1: CREATING VIEWS
=============================================================================

-- Q1: Student course view
CREATE VIEW student_course_view AS
SELECT
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    c.course_code,
    c.course_name,
    e.grade
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN courses c ON e.course_id = c.course_id;

-- Q2: Instructor department view
CREATE VIEW instructor_dept_view AS
SELECT
    CONCAT(i.first_name, ' ', i.last_name) AS instructor_name,
    d.dept_name,
    i.salary
FROM instructors i
LEFT JOIN departments d ON i.dept_id = d.dept_id;

-- Q3: Course popularity view
CREATE VIEW course_popularity AS
SELECT
    c.course_code,
    c.course_name,
    COUNT(e.enrollment_id) AS enrollment_count
FROM courses c
LEFT JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_code, c.course_name;

-- Q4: Unpopular courses
SELECT * FROM course_popularity
WHERE enrollment_count < 2;

=============================================================================
 EXERCISE 2: USING VIEWS
=============================================================================

-- Q5: Grades above 90
SELECT * FROM student_course_view
WHERE grade > 90
ORDER BY grade DESC;

-- Q6: Highest paid per department
SELECT dept_name, MAX(salary) AS highest_salary
FROM instructor_dept_view
GROUP BY dept_name;

-- Q7: Drop view
DROP VIEW IF EXISTS student_course_view;

=============================================================================
 EXERCISE 3: CTEs
=============================================================================

-- Q8: High GPA students
WITH high_gpa AS (
    SELECT * FROM students WHERE gpa >= 3.7
)
SELECT first_name, last_name, gpa
FROM high_gpa
ORDER BY gpa DESC;

-- Q9: Course stats
WITH course_stats AS (
    SELECT
        c.course_code,
        c.course_name,
        ROUND(AVG(e.grade), 2) AS avg_grade,
        MIN(e.grade) AS min_grade,
        MAX(e.grade) AS max_grade
    FROM courses c
    JOIN enrollments e ON c.course_id = e.course_id
    GROUP BY c.course_code, c.course_name
)
SELECT * FROM course_stats
WHERE avg_grade > 80;

-- Q10: Above-average budget departments
WITH avg_budget AS (
    SELECT AVG(budget) AS avg_budget FROM departments
)
SELECT d.dept_name, d.budget
FROM departments d
CROSS JOIN avg_budget ab
WHERE d.budget > ab.avg_budget;

-- Q11: Multiple CTEs
WITH
active_students AS (
    SELECT DISTINCT s.student_id, s.first_name, s.last_name, s.major
    FROM students s
    JOIN enrollments e ON s.student_id = e.student_id
),
active_cs AS (
    SELECT * FROM active_students WHERE major = 'Computer Science'
)
SELECT first_name, last_name, major
FROM active_cs;

=============================================================================
 EXERCISE 4: ADVANCED CTEs
=============================================================================

-- Q12: Students above overall average grade
WITH student_avg AS (
    SELECT
        s.student_id,
        CONCAT(s.first_name, ' ', s.last_name) AS student_name,
        AVG(e.grade) AS avg_grade
    FROM students s
    JOIN enrollments e ON s.student_id = e.student_id
    GROUP BY s.student_id
),
overall_avg AS (
    SELECT AVG(avg_grade) AS overall_avg_grade FROM student_avg
)
SELECT student_name, ROUND(avg_grade, 2) AS avg_grade
FROM student_avg, overall_avg
WHERE avg_grade > overall_avg.overall_avg_grade;

-- Q13: Even numbers 2 to 20
WITH RECURSIVE evens AS (
    SELECT 2 AS n
    UNION ALL
    SELECT n + 2 FROM evens WHERE n < 20
)
SELECT * FROM evens;

-- Q14: Months of 2025
WITH RECURSIVE months AS (
    SELECT '2025-01-01' AS dt
    UNION ALL
    SELECT DATE_ADD(dt, INTERVAL 1 MONTH)
    FROM months WHERE dt < '2025-12-01'
)
SELECT dt FROM months;

-- Q15: Top 2 per major
WITH ranked_students AS (
    SELECT
        major,
        first_name,
        last_name,
        gpa,
        ROW_NUMBER() OVER (PARTITION BY major ORDER BY gpa DESC) AS rank
    FROM students
)
SELECT major, first_name, last_name, gpa, rank
FROM ranked_students
WHERE rank <= 2;
