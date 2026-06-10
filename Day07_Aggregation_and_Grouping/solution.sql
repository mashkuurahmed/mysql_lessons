=============================================================================
 DAY 7: SOLUTIONS
=============================================================================

USE university;

=============================================================================
 EXERCISE 1: BASIC AGGREGATES
=============================================================================

-- Q1: Total instructors
SELECT COUNT(*) AS total_instructors FROM instructors;

-- Q2: Total budget
SELECT SUM(budget) AS total_budget FROM departments;

-- Q3: Average GPA (rounded)
SELECT ROUND(AVG(gpa), 2) AS avg_gpa FROM students;

-- Q4: Highest and lowest salary
SELECT MAX(salary) AS highest_salary, MIN(salary) AS lowest_salary
FROM instructors;

-- Q5: Enrollments with grade >= 90
SELECT COUNT(*) AS high_grades
FROM enrollments
WHERE grade >= 90;

=============================================================================
 EXERCISE 2: GROUP BY
=============================================================================

-- Q6: Students per major
SELECT major, COUNT(*) AS student_count
FROM students
GROUP BY major;

-- Q7: Average GPA per department
SELECT d.dept_name, ROUND(AVG(s.gpa), 2) AS avg_gpa
FROM students s
JOIN departments d ON s.dept_id = d.dept_id
GROUP BY d.dept_name;

-- Q8: Courses per instructor
SELECT CONCAT(i.first_name, ' ', i.last_name) AS instructor_name,
       COUNT(c.course_id) AS course_count
FROM instructors i
LEFT JOIN courses c ON i.instructor_id = c.instructor_id
GROUP BY i.instructor_id, i.first_name, i.last_name;

-- Q9: Total credits per department
SELECT d.dept_name, SUM(c.credits) AS total_credits
FROM departments d
JOIN courses c ON d.dept_id = c.dept_id
GROUP BY d.dept_name;

-- Q10: Enrollments per course
SELECT c.course_code, c.course_name, COUNT(e.enrollment_id) AS enrollment_count
FROM courses c
LEFT JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_code, c.course_name;

=============================================================================
 EXERCISE 3: HAVING
=============================================================================

-- Q11: Majors with at least 2 students
SELECT major, COUNT(*) AS student_count
FROM students
GROUP BY major
HAVING COUNT(*) >= 2;

-- Q12: Depts with avg salary > $85k
SELECT d.dept_name, ROUND(AVG(i.salary), 2) AS avg_salary
FROM instructors i
JOIN departments d ON i.dept_id = d.dept_id
GROUP BY d.dept_name
HAVING AVG(i.salary) > 85000;

-- Q13: Courses with at least 2 enrollments
SELECT c.course_code, c.course_name, COUNT(e.enrollment_id) AS enrollment_count
FROM courses c
JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_code, c.course_name
HAVING COUNT(e.enrollment_id) >= 2;

-- Q14: Instructors teaching more than 1 course
SELECT CONCAT(i.first_name, ' ', i.last_name) AS instructor_name,
       COUNT(c.course_id) AS course_count
FROM instructors i
JOIN courses c ON i.instructor_id = c.instructor_id
GROUP BY i.instructor_id
HAVING COUNT(c.course_id) > 1;

=============================================================================
 EXERCISE 4: COMBINED ANALYSIS
=============================================================================

-- Q15: Major analysis
SELECT
    major,
    COUNT(*) AS student_count,
    ROUND(AVG(gpa), 2) AS avg_gpa,
    MIN(gpa) AS min_gpa,
    MAX(gpa) AS max_gpa
FROM students
GROUP BY major
HAVING COUNT(*) >= 1
ORDER BY avg_gpa DESC;

-- Q16: Total salary per department > $150k
SELECT d.dept_name, SUM(i.salary) AS total_salary
FROM instructors i
JOIN departments d ON i.dept_id = d.dept_id
GROUP BY d.dept_name
HAVING SUM(i.salary) > 150000;

-- Q17: Courses per semester
SELECT
    semester,
    COUNT(*) AS course_count,
    AVG(max_capacity) AS avg_capacity
FROM courses
GROUP BY semester
ORDER BY semester;

-- Q18: Average grade per course (avg > 70)
SELECT
    c.course_code,
    c.course_name,
    ROUND(AVG(e.grade), 2) AS avg_grade
FROM courses c
JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_code, c.course_name
HAVING AVG(e.grade) > 70
ORDER BY avg_grade DESC;
