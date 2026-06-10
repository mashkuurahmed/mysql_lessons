=============================================================================
 DAY 8: SOLUTIONS
=============================================================================

USE university;

=============================================================================
 EXERCISE 1: BASIC JOINS
=============================================================================

-- Q1: Students with department names
SELECT s.first_name, s.last_name, s.major, d.dept_name
FROM students s
INNER JOIN departments d ON s.dept_id = d.dept_id;

-- Q2: Courses with instructor names
SELECT c.course_code, c.course_name,
       CONCAT(i.first_name, ' ', i.last_name) AS instructor
FROM courses c
INNER JOIN instructors i ON c.instructor_id = i.instructor_id;

-- Q3: Enrollments with student name and course code
SELECT CONCAT(s.first_name, ' ', s.last_name) AS student,
       c.course_code, e.grade
FROM enrollments e
INNER JOIN students s ON e.student_id = s.student_id
INNER JOIN courses c ON e.course_id = c.course_id;

-- Q4: Instructors with department names
SELECT CONCAT(i.first_name, ' ', i.last_name) AS instructor,
       d.dept_name, i.salary
FROM instructors i
INNER JOIN departments d ON i.dept_id = d.dept_id;

=============================================================================
 EXERCISE 2: JOINS WITH AGGREGATION
=============================================================================

-- Q5: Average grade per department
SELECT d.dept_name, ROUND(AVG(e.grade), 2) AS avg_grade
FROM enrollments e
INNER JOIN courses c ON e.course_id = c.course_id
INNER JOIN departments d ON c.dept_id = d.dept_id
GROUP BY d.dept_name;

-- Q6: Courses per student
SELECT CONCAT(s.first_name, ' ', s.last_name) AS student,
       COUNT(e.enrollment_id) AS course_count
FROM students s
INNER JOIN enrollments e ON s.student_id = e.student_id
GROUP BY s.student_id
ORDER BY course_count DESC;

-- Q7: Average GPA per department
SELECT d.dept_name, ROUND(AVG(s.gpa), 2) AS avg_gpa
FROM students s
INNER JOIN departments d ON s.dept_id = d.dept_id
GROUP BY d.dept_name
ORDER BY avg_gpa DESC;

-- Q8: Student count per department
SELECT d.dept_name, COUNT(s.student_id) AS student_count
FROM departments d
INNER JOIN students s ON d.dept_id = s.dept_id
GROUP BY d.dept_name
ORDER BY student_count DESC;

=============================================================================
 EXERCISE 3: JOINS WITH FILTERS
=============================================================================

-- Q9: CS students and their courses
SELECT CONCAT(s.first_name, ' ', s.last_name) AS student,
       c.course_code, c.course_name, e.grade
FROM students s
INNER JOIN enrollments e ON s.student_id = e.student_id
INNER JOIN courses c ON e.course_id = c.course_id
WHERE s.major = 'Computer Science';

-- Q10: Courses by instructors hired after 2015
SELECT c.course_code, c.course_name,
       CONCAT(i.first_name, ' ', i.last_name) AS instructor,
       i.hire_date
FROM courses c
INNER JOIN instructors i ON c.instructor_id = i.instructor_id
WHERE YEAR(i.hire_date) >= 2015
ORDER BY i.hire_date;

-- Q11: High grades (90+)
SELECT CONCAT(s.first_name, ' ', s.last_name) AS student,
       c.course_code, e.grade
FROM enrollments e
INNER JOIN students s ON e.student_id = s.student_id
INNER JOIN courses c ON e.course_id = c.course_id
WHERE e.grade >= 90
ORDER BY e.grade DESC;

-- Q12: Students taking courses outside their department
SELECT CONCAT(s.first_name, ' ', s.last_name) AS student,
       s.major AS student_major,
       c.course_code,
       d.dept_name AS course_dept
FROM students s
INNER JOIN enrollments e ON s.student_id = e.student_id
INNER JOIN courses c ON e.course_id = c.course_id
INNER JOIN departments d ON c.dept_id = d.dept_id
WHERE s.dept_id <> c.dept_id;

=============================================================================
 EXERCISE 4: ADVANCED ANALYSIS
=============================================================================

-- Q13: Highest grade per course
SELECT c.course_code, c.course_name,
       MAX(e.grade) AS top_grade,
       CONCAT(s.first_name, ' ', s.last_name) AS student
FROM courses c
INNER JOIN enrollments e ON c.course_id = e.course_id
INNER JOIN students s ON e.student_id = s.student_id
GROUP BY c.course_code, c.course_name;

-- Q14: Top 5 students by average grade
SELECT CONCAT(s.first_name, ' ', s.last_name) AS student,
       ROUND(AVG(e.grade), 2) AS avg_grade,
       COUNT(e.enrollment_id) AS courses_taken
FROM students s
INNER JOIN enrollments e ON s.student_id = e.student_id
GROUP BY s.student_id
ORDER BY avg_grade DESC
LIMIT 5;

-- Q15: Courses and instructors per department
SELECT d.dept_name,
       COUNT(DISTINCT c.course_id) AS course_count,
       COUNT(DISTINCT i.instructor_id) AS instructor_count
FROM departments d
LEFT JOIN courses c ON d.dept_id = c.dept_id
LEFT JOIN instructors i ON d.dept_id = i.dept_id
GROUP BY d.dept_name;

-- Q16: Instructors teaching in their own department
SELECT CONCAT(i.first_name, ' ', i.last_name) AS instructor,
       d.dept_name, c.course_code
FROM instructors i
INNER JOIN courses c ON i.instructor_id = c.instructor_id
INNER JOIN departments d ON i.dept_id = d.dept_id
WHERE i.dept_id = c.dept_id;
