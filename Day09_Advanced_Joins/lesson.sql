=============================================================================
 DAY 9: ADVANCED JOINS - LEFT, RIGHT, SELF JOINS
=============================================================================
 While INNER JOIN only returns matching rows, OUTER JOINS preserve
 non-matching rows from one or both tables.

USE university;

=============================================================================
 LEFT JOIN (aka LEFT OUTER JOIN)
=============================================================================
 Returns ALL rows from the LEFT table, even if there's no match
 in the RIGHT table. Non-matching right-side columns show as NULL.

-- Students who may or may not have enrollments
SELECT s.first_name, s.last_name, e.enrollment_id
FROM students s
LEFT JOIN enrollments e ON s.student_id = e.student_id;

-- Result: all 20 students appear, but some have NULL enrollment_id
-- (meaning they have no enrollments in this semester)

-- Find students with NO enrollments
SELECT s.first_name, s.last_name, s.student_id
FROM students s
LEFT JOIN enrollments e ON s.student_id = e.student_id
WHERE e.enrollment_id IS NULL;

-- Courses that may or may not have an instructor assigned
SELECT c.course_code, c.course_name,
       CONCAT(i.first_name, ' ', i.last_name) AS instructor
FROM courses c
LEFT JOIN instructors i ON c.instructor_id = i.instructor_id;

-- Note: HIS101 (World History) has instructor_id = NULL, so it shows
-- instructor as NULL

-- Departments with their course counts (including departments with 0 courses)
SELECT d.dept_name, COUNT(c.course_id) AS course_count
FROM departments d
LEFT JOIN courses c ON d.dept_id = c.dept_id
GROUP BY d.dept_name;

-- All instructors and their courses (including those with no courses)
SELECT CONCAT(i.first_name, ' ', i.last_name) AS instructor,
       c.course_code, c.course_name
FROM instructors i
LEFT JOIN courses c ON i.instructor_id = c.instructor_id
ORDER BY instructor;

=============================================================================
 LEFT JOIN vs INNER JOIN - VISUAL COMPARISON
=============================================================================

-- INNER JOIN: only students with enrollments
SELECT DISTINCT s.first_name, s.last_name
FROM students s
INNER JOIN enrollments e ON s.student_id = e.student_id;

-- LEFT JOIN: all students (including those with no enrollments)
SELECT DISTINCT s.first_name, s.last_name
FROM students s
LEFT JOIN enrollments e ON s.student_id = e.student_id;

-- To find students NOT in the enrollments table:
SELECT s.first_name, s.last_name
FROM students s
LEFT JOIN enrollments e ON s.student_id = e.student_id
WHERE e.student_id IS NULL;

=============================================================================
 RIGHT JOIN (aka RIGHT OUTER JOIN)
=============================================================================
 Same as LEFT JOIN but reversed: ALL rows from the RIGHT table.

-- Same query as above, but using RIGHT JOIN
-- All courses with their students (including courses with no enrollments)
SELECT c.course_code, c.course_name,
       CONCAT(s.first_name, ' ', s.last_name) AS student
FROM enrollments e
RIGHT JOIN students s ON e.student_id = s.student_id
RIGHT JOIN courses c ON e.course_id = c.course_id;

-- Tip: Most developers use LEFT JOIN exclusively and just swap table order
-- LEFT JOIN is more common than RIGHT JOIN

=============================================================================
 FULL OUTER JOIN (Simulated in MySQL)
=============================================================================
 MySQL doesn't support FULL OUTER JOIN natively, but we can simulate it
 with a UNION of LEFT JOIN and RIGHT JOIN.

-- All students and courses combinations (even if no matches)
SELECT s.first_name, s.last_name, c.course_code
FROM students s
LEFT JOIN enrollments e ON s.student_id = e.student_id
LEFT JOIN courses c ON e.course_id = c.course_id
UNION
SELECT s.first_name, s.last_name, c.course_code
FROM students s
RIGHT JOIN enrollments e ON s.student_id = e.student_id
RIGHT JOIN courses c ON e.course_id = c.course_id;

=============================================================================
 SELF JOIN - JOINING A TABLE TO ITSELF
=============================================================================
 Useful for hierarchical data (e.g., employees and managers, course
 prerequisites).

-- Although our schema doesn't have a manager_id, let's use a self-join
-- on instructors to pair instructors within the same department

-- Pair instructors in the same department
SELECT
    CONCAT(a.first_name, ' ', a.last_name) AS instructor1,
    CONCAT(b.first_name, ' ', b.last_name) AS instructor2,
    a.dept_id
FROM instructors a
INNER JOIN instructors b ON a.dept_id = b.dept_id
    AND a.instructor_id < b.instructor_id
ORDER BY a.dept_id;

-- The a.instructor_id < b.instructor_id condition prevents duplicates
-- and pairing an instructor with themselves.

-- Practical example: Find courses in the same department
SELECT
    a.course_code AS course_1,
    b.course_code AS course_2,
    d.dept_name
FROM courses a
INNER JOIN courses b ON a.dept_id = b.dept_id
    AND a.course_id < b.course_id
INNER JOIN departments d ON a.dept_id = d.dept_id
ORDER BY d.dept_name, course_1;

=============================================================================
 CROSS JOIN
=============================================================================
 Produces a Cartesian product - every row from table A paired with
 every row from table B. Use with caution!

-- Every student paired with every course (240 combinations)
SELECT s.first_name, s.last_name, c.course_code
FROM students s
CROSS JOIN courses c
LIMIT 20;

-- Useful for generating reports (e.g., all students x all courses
-- to see who's missing enrollments)

=============================================================================
 JOINING 4+ TABLES
=============================================================================

-- A complete picture: student -> enrollment -> course -> instructor -> dept
SELECT
    s.first_name AS student_first,
    s.last_name AS student_last,
    c.course_code,
    c.course_name,
    e.grade,
    CONCAT(i.first_name, ' ', i.last_name) AS instructor,
    d.dept_name AS department
FROM students s
INNER JOIN enrollments e ON s.student_id = e.student_id
INNER JOIN courses c ON e.course_id = c.course_id
INNER JOIN instructors i ON c.instructor_id = i.instructor_id
INNER JOIN departments d ON c.dept_id = d.dept_id
WHERE e.grade >= 90
ORDER BY e.grade DESC;

=============================================================================
 PRACTICE QUERIES
=============================================================================

-- 1. Show all departments and count their courses (including 0)
-- 2. Find instructors who are NOT assigned to any course
-- 3. List all students with their enrollments (including those with none)
-- 4. Find courses that have no enrollments
-- 5. Use self-join to pair courses with their prerequisites (if we had that)
-- 6. Show all instructors and their department names (LEFT JOIN)
