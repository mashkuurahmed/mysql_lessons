=============================================================================
 DAY 16: CAPSTONE SOLUTIONS
=============================================================================

USE university;

=============================================================================
 PART 1: BASIC REPORTING
=============================================================================

-- Q1: Students sorted by GPA descending
SELECT student_id, first_name, last_name, major, gpa
FROM students
ORDER BY gpa DESC;

-- Q2: Top 5 highest-paid instructors with departments
SELECT CONCAT(i.first_name, ' ', i.last_name) AS instructor,
       d.dept_name, i.salary
FROM instructors i
JOIN departments d ON i.dept_id = d.dept_id
ORDER BY i.salary DESC
LIMIT 5;

-- Q3: Unique department/building combinations
SELECT DISTINCT dept_name, building
FROM departments
ORDER BY dept_name;

=============================================================================
 PART 2: FILTERING & FUNCTIONS
=============================================================================

-- Q4: Filtered students
SELECT first_name, last_name, major, gpa, enrollment_date
FROM students
WHERE gpa BETWEEN 3.0 AND 3.8
  AND major <> 'Computer Science'
  AND YEAR(enrollment_date) = 2022
ORDER BY gpa DESC;

-- Q5: Full name and email domain
SELECT
    CONCAT(first_name, ' ', last_name) AS full_name,
    email,
    SUBSTRING(email, INSTR(email, '@') + 1) AS email_domain
FROM students;

-- Q6: Student ages
SELECT
    first_name,
    last_name,
    date_of_birth,
    TIMESTAMPDIFF(YEAR, date_of_birth, CURDATE()) AS age_in_years
FROM students
WHERE date_of_birth IS NOT NULL;

=============================================================================
 PART 3: AGGREGATION & GROUPING
=============================================================================

-- Q7: Major statistics
SELECT
    major,
    COUNT(*) AS student_count,
    ROUND(AVG(gpa), 2) AS avg_gpa,
    MAX(gpa) AS highest_gpa,
    MIN(gpa) AS lowest_gpa
FROM students
GROUP BY major
ORDER BY avg_gpa DESC;

-- Q8: Departments with high total salary
SELECT d.dept_name,
       ROUND(SUM(i.salary), 2) AS total_salary,
       COUNT(i.instructor_id) AS instructor_count
FROM departments d
JOIN instructors i ON d.dept_id = i.dept_id
GROUP BY d.dept_name
HAVING SUM(i.salary) > 150000;

-- Q9: Course grade averages (at least 2 enrollments)
SELECT c.course_code, c.course_name,
       ROUND(AVG(e.grade), 2) AS avg_grade,
       COUNT(e.enrollment_id) AS enrollment_count
FROM courses c
JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_code, c.course_name
HAVING COUNT(e.enrollment_id) >= 2
ORDER BY avg_grade DESC;

=============================================================================
 PART 4: JOINS
=============================================================================

-- Q10: All students with enrollments (include those with none)
SELECT CONCAT(s.first_name, ' ', s.last_name) AS student_name,
       c.course_code, c.course_name, e.grade
FROM students s
LEFT JOIN enrollments e ON s.student_id = e.student_id
LEFT JOIN courses c ON e.course_id = c.course_id
ORDER BY s.last_name;

-- Q11: Students taking courses outside their department
SELECT CONCAT(s.first_name, ' ', s.last_name) AS student_name,
       s.major AS student_major,
       c.course_code,
       d.dept_name AS course_dept_name
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN courses c ON e.course_id = c.course_id
JOIN departments d ON c.dept_id = d.dept_id
WHERE s.dept_id <> c.dept_id;

-- Q12: Instructors with course counts
SELECT CONCAT(i.first_name, ' ', i.last_name) AS instructor,
       d.dept_name,
       COUNT(c.course_id) AS course_count,
       i.salary
FROM instructors i
LEFT JOIN departments d ON i.dept_id = d.dept_id
LEFT JOIN courses c ON i.instructor_id = c.instructor_id
GROUP BY i.instructor_id
ORDER BY course_count DESC;

=============================================================================
 PART 5: SUBQUERIES
=============================================================================

-- Q13: Students above their major's average GPA (correlated)
SELECT first_name, last_name, major, gpa
FROM students s
WHERE gpa > (
    SELECT AVG(gpa)
    FROM students
    WHERE major = s.major
);

-- Q14: Course(s) with highest enrollment
SELECT c.course_code, c.course_name, COUNT(e.enrollment_id) AS enrollment_count
FROM courses c
JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_code, c.course_name
HAVING COUNT(e.enrollment_id) = (
    SELECT MAX(cnt) FROM (
        SELECT COUNT(*) AS cnt FROM enrollments GROUP BY course_id
    ) AS counts
);

-- Q15: Instructors above dept average salary
SELECT CONCAT(i.first_name, ' ', i.last_name) AS instructor_name,
       d.dept_name,
       i.salary,
       ROUND(dept_avg.avg_salary, 2) AS dept_avg_salary
FROM instructors i
JOIN departments d ON i.dept_id = d.dept_id
JOIN (
    SELECT dept_id, AVG(salary) AS avg_salary
    FROM instructors
    GROUP BY dept_id
) dept_avg ON i.dept_id = dept_avg.dept_id
WHERE i.salary > dept_avg.avg_salary;

=============================================================================
 PART 6: WINDOW FUNCTIONS
=============================================================================

-- Q16: Rank students within major by GPA
SELECT major, first_name, last_name, gpa,
       DENSE_RANK() OVER (PARTITION BY major ORDER BY gpa DESC) AS rank_in_major
FROM students;

-- Q17: Running total of salaries per department
SELECT d.dept_name,
       CONCAT(i.first_name, ' ', i.last_name) AS instructor_name,
       i.salary,
       SUM(i.salary) OVER (PARTITION BY i.dept_id ORDER BY i.salary DESC) AS dept_running_total
FROM instructors i
JOIN departments d ON i.dept_id = d.dept_id;

-- Q18: Grade analysis with window functions
SELECT CONCAT(s.first_name, ' ', s.last_name) AS student_name,
       c.course_code, e.grade,
       ROUND(AVG(e.grade) OVER (PARTITION BY s.student_id), 2) AS student_avg,
       ROUND(AVG(e.grade) OVER (PARTITION BY c.course_id), 2) AS course_avg,
       ROUND(e.grade - AVG(e.grade) OVER (PARTITION BY c.course_id), 2) AS diff
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN courses c ON e.course_id = c.course_id;

=============================================================================
 PART 7: CTEs & VIEWS
=============================================================================

-- Q19: Departments with above-average budgets and their instructors
WITH dept_avg AS (
    SELECT AVG(budget) AS avg_budget FROM departments
),
rich_depts AS (
    SELECT dept_id, dept_name, budget
    FROM departments
    WHERE budget > (SELECT avg_budget FROM dept_avg)
)
SELECT rd.dept_name, rd.budget,
       CONCAT(i.first_name, ' ', i.last_name) AS instructor_name,
       i.salary
FROM rich_depts rd
JOIN instructors i ON rd.dept_id = i.dept_id;

-- Q20: Student performance view
CREATE OR REPLACE VIEW student_performance AS
SELECT
    s.student_id,
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    s.major,
    s.gpa,
    COUNT(e.enrollment_id) AS courses_taken,
    ROUND(AVG(e.grade), 2) AS avg_grade
FROM students s
LEFT JOIN enrollments e ON s.student_id = e.student_id
GROUP BY s.student_id;

-- Query the view
SELECT * FROM student_performance
WHERE gpa > 3.0
  AND courses_taken >= 2
  AND avg_grade > 85;

-- Q21: Multi-step CTE analysis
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
SELECT sa.student_name,
       ROUND(sa.avg_grade, 2) AS avg_grade,
       ROUND(oa.overall_avg_grade, 2) AS overall_avg,
       ROUND(sa.avg_grade - oa.overall_avg_grade, 2) AS diff
FROM student_avg sa
CROSS JOIN overall_avg oa
WHERE sa.avg_grade > oa.overall_avg_grade
ORDER BY diff DESC;

=============================================================================
 PART 8: DESIGN & OPTIMIZATION
=============================================================================

-- Q22: Index on enrollments.grade
-- Before:
EXPLAIN SELECT * FROM enrollments WHERE grade > 90;

-- Add index:
CREATE INDEX idx_enrollments_grade ON enrollments(grade);

-- After:
EXPLAIN SELECT * FROM enrollments WHERE grade > 90;

-- Q23: Grade book system design
-- CREATE TABLE teachers (
--     teacher_id INT PRIMARY KEY AUTO_INCREMENT,
--     first_name VARCHAR(50) NOT NULL,
--     last_name VARCHAR(50) NOT NULL,
--     email VARCHAR(100) UNIQUE NOT NULL
-- );
--
-- CREATE TABLE students (
--     student_id INT PRIMARY KEY AUTO_INCREMENT,
--     first_name VARCHAR(50) NOT NULL,
--     last_name VARCHAR(50) NOT NULL,
--     email VARCHAR(100) UNIQUE NOT NULL
-- );
--
-- CREATE TABLE assignments (
--     assignment_id INT PRIMARY KEY AUTO_INCREMENT,
--     teacher_id INT NOT NULL,
--     title VARCHAR(200) NOT NULL,
--     description TEXT,
--     max_points DECIMAL(6,2) NOT NULL,
--     due_date DATE NOT NULL,
--     created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
--     FOREIGN KEY (teacher_id) REFERENCES teachers(teacher_id),
--     CHECK (max_points > 0)
-- );
--
-- CREATE TABLE submissions (
--     submission_id INT PRIMARY KEY AUTO_INCREMENT,
--     assignment_id INT NOT NULL,
--     student_id INT NOT NULL,
--     submitted_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
--     grade DECIMAL(6,2),
--     graded_date DATETIME,
--     feedback TEXT,
--     FOREIGN KEY (assignment_id) REFERENCES assignments(assignment_id) ON DELETE CASCADE,
--     FOREIGN KEY (student_id) REFERENCES students(student_id) ON DELETE CASCADE,
--     UNIQUE KEY unique_submission (assignment_id, student_id),
--     CHECK (grade >= 0 AND grade <= (SELECT max_points FROM assignments
--            WHERE assignment_id = submissions.assignment_id))
-- );

=============================================================================
 PART 9: FREE-FORM ANALYSIS (EXAMPLE)
=============================================================================

-- Q24: Which department has the best-performing students?
-- This could be measured by average GPA or average grade in courses.

-- By average GPA:
SELECT d.dept_name,
       COUNT(s.student_id) AS student_count,
       ROUND(AVG(s.gpa), 2) AS avg_gpa
FROM departments d
JOIN students s ON d.dept_id = s.dept_id
GROUP BY d.dept_name
ORDER BY avg_gpa DESC
LIMIT 1;

-- By average grade in enrollments:
SELECT d.dept_name,
       COUNT(DISTINCT s.student_id) AS student_count,
       ROUND(AVG(e.grade), 2) AS avg_course_grade
FROM departments d
JOIN students s ON d.dept_id = s.dept_id
JOIN enrollments e ON s.student_id = e.student_id
GROUP BY d.dept_name
ORDER BY avg_course_grade DESC
LIMIT 1;
