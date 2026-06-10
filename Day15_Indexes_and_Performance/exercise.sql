=============================================================================
 DAY 15: EXERCISE - INDEXES & PERFORMANCE
=============================================================================

USE university;

=============================================================================
 EXERCISE 1: EXPLORING EXISTING INDEXES
=============================================================================

-- Q1: Show all indexes on the 'students' table



-- Q2: Show all indexes on the 'enrollments' table



-- Q3: Show all indexes on the 'courses' table



-- Q4: Show all indexes on the 'instructors' table



-- Q5: Which foreign key columns are missing indexes
--     based on your exploration?



=============================================================================
 EXERCISE 2: USING EXPLAIN
=============================================================================

-- Q6: Use EXPLAIN to analyze this query:
--     SELECT * FROM students WHERE last_name = 'Johnson'
--     Note the type, possible_keys, key, and rows columns



-- Q7: Use EXPLAIN to analyze this query:
--     SELECT * FROM enrollments WHERE student_id = 5



-- Q8: Use EXPLAIN to analyze this JOIN query:
--     SELECT s.first_name, c.course_name
--     FROM students s
--     JOIN enrollments e ON s.student_id = e.student_id
--     JOIN courses c ON e.course_id = c.course_id



=============================================================================
 EXERCISE 3: CREATING INDEXES
=============================================================================

-- Q9: Create an index on the students table for the last_name column
--     Name it: idx_students_last_name



-- Q10: Create a composite index on enrollments for (student_id, course_id)
--      Name it: idx_enrollments_student_course



-- Q11: Create an index on the instructors table for salary
--      Name it: idx_instructors_salary



-- Q12: Create an index on courses for dept_id
--      Name it: idx_courses_dept



=============================================================================
 EXERCISE 4: SARGABLE QUERIES
=============================================================================

-- Q13: Rewrite this query to be sargable (index-friendly):
--      SELECT * FROM students WHERE YEAR(enrollment_date) = 2023



-- Q14: Rewrite this query to be sargable:
--      SELECT * FROM instructors WHERE MONTH(hire_date) = 3



-- Q15: Rewrite this query to be sargable:
--      SELECT * FROM courses WHERE credits BETWEEN 3 AND 5
--      (this one is already sargable - explain why)



=============================================================================
 EXERCISE 5: OPTIMIZATION ANALYSIS
=============================================================================

-- Q16: Compare IN vs EXISTS using EXPLAIN:
--      IN version:
--      SELECT * FROM students
--      WHERE student_id IN (SELECT student_id FROM enrollments)
--
--      EXISTS version:
--      SELECT * FROM students s
--      WHERE EXISTS (SELECT 1 FROM enrollments e WHERE e.student_id = s.student_id)
--
--      Which one looks more efficient based on the EXPLAIN output?



-- Q17: Add appropriate indexes to the following foreign key columns:
--      - courses.instructor_id
--      - courses.dept_id
--      - instructors.dept_id
--      - enrollments.student_id
--      - enrollments.course_id



-- Q18: After creating indexes, re-run EXPLAIN on the JOIN query
--      from Q8. Did the rows examined or key change?
