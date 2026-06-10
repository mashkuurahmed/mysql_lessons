=============================================================================
 DAY 15: SOLUTIONS
=============================================================================

USE university;

=============================================================================
 EXERCISE 1: EXPLORING EXISTING INDEXES
=============================================================================

-- Q1: Indexes on students
SHOW INDEX FROM students;

-- Q2: Indexes on enrollments
SHOW INDEX FROM enrollments;

-- Q3: Indexes on courses
SHOW INDEX FROM courses;

-- Q4: Indexes on instructors
SHOW INDEX FROM instructors;

-- Q5: Missing foreign key indexes:
--     enrollments.student_id might not have an index
--     enrollments.course_id might not have an index
--     courses.instructor_id might not have an index
--     courses.dept_id might not have an index
--     students.dept_id might not have an index
--     instructors.dept_id might not have an index
--     Only PRIMARY KEYs and UNIQUEs are automatically indexed.

=============================================================================
 EXERCISE 2: USING EXPLAIN
=============================================================================

-- Q6: Analyze simple WHERE query
EXPLAIN SELECT * FROM students WHERE last_name = 'Johnson';

-- Q7: Analyze foreign key query
EXPLAIN SELECT * FROM enrollments WHERE student_id = 5;

-- Q8: Analyze JOIN query
EXPLAIN SELECT s.first_name, c.course_name
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN courses c ON e.course_id = c.course_id;

=============================================================================
 EXERCISE 3: CREATING INDEXES
=============================================================================

-- Q9: Index on last_name
CREATE INDEX idx_students_last_name ON students(last_name);

-- Q10: Composite index on enrollments
CREATE INDEX idx_enrollments_student_course ON enrollments(student_id, course_id);

-- Q11: Index on instructors salary
CREATE INDEX idx_instructors_salary ON instructors(salary);

-- Q12: Index on courses dept_id
CREATE INDEX idx_courses_dept ON courses(dept_id);

=============================================================================
 EXERCISE 4: SARGABLE QUERIES
=============================================================================

-- Q13: Instead of YEAR(enrollment_date) = 2023
SELECT * FROM students
WHERE enrollment_date >= '2023-01-01'
  AND enrollment_date < '2024-01-01';

-- Q14: Instead of MONTH(hire_date) = 3
-- (This is trickier - you'd need the specific year too)
SELECT * FROM instructors
WHERE hire_date >= '2020-03-01'
  AND hire_date < '2020-04-01';
-- Or if you want March of any year, a range index won't help much.
-- But if you know the year, use it!

-- Q15: credits BETWEEN 3 AND 5
-- This IS already sargable!
-- BETWEEN is converted to >= AND <= internally,
-- and MySQL can use an index on the credits column.
-- No rewrite needed. It's already index-friendly.

=============================================================================
 EXERCISE 5: OPTIMIZATION ANALYSIS
=============================================================================

-- Q16: IN vs EXISTS comparison
EXPLAIN SELECT * FROM students
WHERE student_id IN (SELECT student_id FROM enrollments);

EXPLAIN SELECT * FROM students s
WHERE EXISTS (SELECT 1 FROM enrollments e WHERE e.student_id = s.student_id);

-- For small datasets, both are similar.
-- For large datasets, EXISTS can be faster because it stops
-- scanning as soon as it finds a match.
-- With modern MySQL optimizers, they're often equivalent.

-- Q17: Add foreign key indexes
CREATE INDEX idx_courses_instructor ON courses(instructor_id);
CREATE INDEX idx_courses_dept ON courses(dept_id);
CREATE INDEX idx_instructors_dept ON instructors(dept_id);
CREATE INDEX idx_enrollments_student ON enrollments(student_id);
CREATE INDEX idx_enrollments_course ON enrollments(course_id);

-- Or add them all at once if they don't exist

-- Q18: Re-analyze the JOIN query
EXPLAIN SELECT s.first_name, c.course_name
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN courses c ON e.course_id = c.course_id;
-- Compare with Q8 output to see improvements
