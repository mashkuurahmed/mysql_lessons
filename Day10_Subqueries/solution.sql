=============================================================================
 DAY 10: SOLUTIONS
=============================================================================

USE university;

=============================================================================
 EXERCISE 1: SUBQUERY IN WHERE
=============================================================================

-- Q1: Courses with more credits than average
SELECT course_code, course_name, credits
FROM courses
WHERE credits > (SELECT AVG(credits) FROM courses);

-- Q2: Students with GPA higher than average CS GPA
SELECT first_name, last_name, major, gpa
FROM students
WHERE gpa > (
    SELECT AVG(gpa)
    FROM students
    WHERE major = 'Computer Science'
);

-- Q3: Courses by instructors earning > $90k
SELECT course_code, course_name
FROM courses
WHERE instructor_id IN (
    SELECT instructor_id
    FROM instructors
    WHERE salary > 90000
);

-- Q4: Departments with below-average budget
SELECT dept_name, budget
FROM departments
WHERE budget < (SELECT AVG(budget) FROM departments);

=============================================================================
 EXERCISE 2: IN / NOT IN
=============================================================================

-- Q5: Students enrolled in CS courses
SELECT first_name, last_name
FROM students
WHERE student_id IN (
    SELECT student_id
    FROM enrollments
    WHERE course_id IN (
        SELECT course_id
        FROM courses
        WHERE course_code LIKE 'CS%'
    )
);

-- Q6: Departments with no instructors
SELECT dept_name
FROM departments
WHERE dept_id NOT IN (
    SELECT DISTINCT dept_id
    FROM instructors
    WHERE dept_id IS NOT NULL
);

-- Q7: Courses with no enrollments
SELECT course_code, course_name
FROM courses
WHERE course_id NOT IN (
    SELECT DISTINCT course_id
    FROM enrollments
    WHERE course_id IS NOT NULL
);

-- Q8: Students taking course_id 1 or 3
SELECT first_name, last_name
FROM students
WHERE student_id IN (
    SELECT student_id
    FROM enrollments
    WHERE course_id IN (1, 3)
);

=============================================================================
 EXERCISE 3: EXISTS / NOT EXISTS
=============================================================================

-- Q9: Departments with at least one instructor
SELECT d.dept_name
FROM departments d
WHERE EXISTS (
    SELECT 1
    FROM instructors i
    WHERE i.dept_id = d.dept_id
);

-- Q10: Students with no enrollments
SELECT first_name, last_name
FROM students s
WHERE NOT EXISTS (
    SELECT 1
    FROM enrollments e
    WHERE e.student_id = s.student_id
);

-- Q11: Instructors who teach at least one course
SELECT CONCAT(first_name, ' ', last_name) AS instructor
FROM instructors i
WHERE EXISTS (
    SELECT 1
    FROM courses c
    WHERE c.instructor_id = i.instructor_id
);

=============================================================================
 EXERCISE 4: SUBQUERY IN SELECT AND FROM
=============================================================================

-- Q12: GPA comparison with average
SELECT
    first_name,
    last_name,
    gpa,
    ROUND((SELECT AVG(gpa) FROM students), 2) AS avg_gpa,
    ROUND(gpa - (SELECT AVG(gpa) FROM students), 2) AS diff
FROM students;

-- Q13: Majors with avg GPA above 3.4 (subquery in FROM)
SELECT major, avg_gpa
FROM (
    SELECT major, ROUND(AVG(gpa), 2) AS avg_gpa
    FROM students
    GROUP BY major
) AS major_stats
WHERE avg_gpa > 3.4;

-- Q14: Students above their major's average GPA (correlated)
SELECT first_name, last_name, major, gpa
FROM students s
WHERE gpa > (
    SELECT AVG(gpa)
    FROM students
    WHERE major = s.major
);

-- Q15: Course with the most enrollments
SELECT c.course_code, c.course_name, COUNT(e.enrollment_id) AS enrollment_count
FROM courses c
INNER JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_code, c.course_name
HAVING COUNT(e.enrollment_id) = (
    SELECT MAX(course_count)
    FROM (
        SELECT COUNT(*) AS course_count
        FROM enrollments
        GROUP BY course_id
    ) AS counts
);
