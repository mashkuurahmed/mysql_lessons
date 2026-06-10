=============================================================================
 DAY 9: SOLUTIONS
=============================================================================

USE university;

=============================================================================
 EXERCISE 1: LEFT JOIN
=============================================================================

-- Q1: Courses per department (including 0)
SELECT d.dept_name, COUNT(c.course_id) AS course_count
FROM departments d
LEFT JOIN courses c ON d.dept_id = c.dept_id
GROUP BY d.dept_name;

-- Q2: Instructors with no courses
SELECT CONCAT(i.first_name, ' ', i.last_name) AS instructor
FROM instructors i
LEFT JOIN courses c ON i.instructor_id = c.instructor_id
WHERE c.course_id IS NULL;

-- Q3: Courses with instructors (including NULL)
SELECT c.course_code, c.course_name,
       CONCAT(i.first_name, ' ', i.last_name) AS instructor
FROM courses c
LEFT JOIN instructors i ON c.instructor_id = i.instructor_id;

-- Q4: Enrollments per student (including 0)
SELECT CONCAT(s.first_name, ' ', s.last_name) AS student,
       COUNT(e.enrollment_id) AS enrollment_count
FROM students s
LEFT JOIN enrollments e ON s.student_id = e.student_id
GROUP BY s.student_id
ORDER BY enrollment_count DESC;

=============================================================================
 EXERCISE 2: FINDING MISSING DATA
=============================================================================

-- Q5: Courses with no enrollments
SELECT c.course_code, c.course_name
FROM courses c
LEFT JOIN enrollments e ON c.course_id = e.course_id
WHERE e.enrollment_id IS NULL;

-- Q6: Departments with no courses
SELECT d.dept_name
FROM departments d
LEFT JOIN courses c ON d.dept_id = c.dept_id
WHERE c.course_id IS NULL;

-- Q7: Students not enrolled in any courses
SELECT CONCAT(s.first_name, ' ', s.last_name) AS student, s.major
FROM students s
LEFT JOIN enrollments e ON s.student_id = e.student_id
WHERE e.enrollment_id IS NULL;

-- Q8: Instructors with no courses AND departments with no instructors
-- (Two separate queries combined)

-- Instructors with no courses:
SELECT CONCAT(first_name, ' ', last_name) AS name, 'Instructor' AS type
FROM instructors i
LEFT JOIN courses c ON i.instructor_id = c.instructor_id
WHERE c.course_id IS NULL
UNION
-- Departments with no instructors:
SELECT d.dept_name AS name, 'Department' AS type
FROM departments d
LEFT JOIN instructors i ON d.dept_id = i.dept_id
WHERE i.instructor_id IS NULL;

=============================================================================
 EXERCISE 3: SELF JOIN
=============================================================================

-- Q9: Students with same major
SELECT
    CONCAT(a.first_name, ' ', a.last_name) AS student1,
    CONCAT(b.first_name, ' ', b.last_name) AS student2,
    a.major
FROM students a
INNER JOIN students b ON a.major = b.major
    AND a.student_id < b.student_id
ORDER BY a.major;

-- Q10: Courses with same credits
SELECT
    a.course_code AS course_1,
    b.course_code AS course_2,
    a.credits
FROM courses a
INNER JOIN courses b ON a.credits = b.credits
    AND a.course_id < b.course_id
ORDER BY a.credits;

-- Q11: Instructors hired in same year
SELECT
    CONCAT(a.first_name, ' ', a.last_name) AS instructor1,
    CONCAT(b.first_name, ' ', b.last_name) AS instructor2,
    YEAR(a.hire_date) AS hire_year
FROM instructors a
INNER JOIN instructors b ON YEAR(a.hire_date) = YEAR(b.hire_date)
    AND a.instructor_id < b.instructor_id
ORDER BY hire_year;

=============================================================================
 EXERCISE 4: MULTI-TABLE JOINS & ANALYSIS
=============================================================================

-- Q12: Student's department vs course department
SELECT
    CONCAT(s.first_name, ' ', s.last_name) AS student,
    sd.dept_name AS student_dept,
    c.course_code,
    cd.dept_name AS course_dept
FROM students s
INNER JOIN departments sd ON s.dept_id = sd.dept_id
INNER JOIN enrollments e ON s.student_id = e.student_id
INNER JOIN courses c ON e.course_id = c.course_id
INNER JOIN departments cd ON c.dept_id = cd.dept_id;

-- Q13: Complete grade report (grades >= 85)
SELECT
    CONCAT(s.first_name, ' ', s.last_name) AS student,
    c.course_code,
    c.course_name,
    e.grade,
    CONCAT(i.first_name, ' ', i.last_name) AS instructor,
    d.dept_name AS course_dept
FROM students s
INNER JOIN enrollments e ON s.student_id = e.student_id
INNER JOIN courses c ON e.course_id = c.course_id
INNER JOIN instructors i ON c.instructor_id = i.instructor_id
INNER JOIN departments d ON c.dept_id = d.dept_id
WHERE e.grade >= 85
ORDER BY e.grade DESC;

-- Q14: Departments with both courses AND instructors
SELECT d.dept_name,
       COUNT(DISTINCT c.course_id) AS course_count,
       COUNT(DISTINCT i.instructor_id) AS instructor_count
FROM departments d
LEFT JOIN courses c ON d.dept_id = c.dept_id
LEFT JOIN instructors i ON d.dept_id = i.dept_id
GROUP BY d.dept_name
HAVING COUNT(DISTINCT c.course_id) > 0
   AND COUNT(DISTINCT i.instructor_id) > 0;

-- Q15: Instructors with course counts
SELECT
    CONCAT(i.first_name, ' ', i.last_name) AS instructor,
    COUNT(c.course_id) AS course_count,
    d.dept_name
FROM instructors i
LEFT JOIN courses c ON i.instructor_id = c.instructor_id
LEFT JOIN departments d ON i.dept_id = d.dept_id
GROUP BY i.instructor_id
ORDER BY course_count DESC;
