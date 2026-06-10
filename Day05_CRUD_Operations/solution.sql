=============================================================================
 DAY 5: SOLUTIONS
=============================================================================

USE university;

=============================================================================
 EXERCISE 1: INSERT
=============================================================================

-- Q1: Insert new department
INSERT INTO departments (dept_name, building, budget)
VALUES ('Psychology', 'Freud Building', 600000.00);

-- Q2: Insert new instructor for Psychology
INSERT INTO instructors (first_name, last_name, email, hire_date, dept_id, salary)
VALUES ('Sigmund', 'Freud', 'sfreud@university.edu', '2025-01-15', 9, 85000.00);

-- Q3: Insert Psychology course
INSERT INTO courses (course_code, course_name, credits, instructor_id, dept_id, max_capacity, semester)
VALUES ('PSY101', 'Introduction to Psychology', 3, 11, 9, 50, 'Spring 2026');

-- Q4: Insert 3 students at once
INSERT INTO students (first_name, last_name, email, enrollment_date, major, dept_id)
VALUES
    ('Wendy', 'Adams', 'wadams@uni.edu', '2025-09-01', 'Psychology', 9),
    ('Xavier', 'Park', 'xpark@uni.edu', '2025-09-01', 'Psychology', 9),
    ('Yara', 'Singh', 'ysingh@uni.edu', '2025-09-01', 'Psychology', 9);

=============================================================================
 EXERCISE 2: UPDATE
=============================================================================

-- Q5: Update Physics budget
UPDATE departments
SET budget = 1200000.00
WHERE dept_name = 'Physics';

-- Q6: Give Mathematics instructors a 7.5% raise
UPDATE instructors
SET salary = salary * 1.075
WHERE dept_id = (SELECT dept_id FROM departments WHERE dept_name = 'Mathematics');

-- Q7: Rename CS101
UPDATE courses
SET course_name = 'Intro to Programming (Python)'
WHERE course_code = 'CS101';

-- Q8: Boost CS students GPA (capped at 4.0)
UPDATE students
SET gpa = LEAST(gpa + 0.2, 4.0)
WHERE major = 'Computer Science';

=============================================================================
 EXERCISE 3: DELETE
=============================================================================

-- Q9: Delete Yara Singh
DELETE FROM students
WHERE first_name = 'Yara' AND last_name = 'Singh';

-- Q10: Delete failing enrollments
DELETE FROM enrollments
WHERE grade < 60;

=============================================================================
 EXERCISE 4: COMBINING OPERATIONS
=============================================================================

-- Q11: Update credits_earned for student 1
UPDATE students
SET credits_earned = 60
WHERE student_id = 1;

-- Verify
SELECT * FROM students WHERE student_id = 1;

-- Q12: Insert enrollment and update GPA
INSERT INTO enrollments (student_id, course_id, grade)
VALUES (1, 3, 97.00);

UPDATE students
SET gpa = 3.90
WHERE student_id = 1;

-- Verify
SELECT s.first_name, s.last_name, s.gpa, e.grade, c.course_code
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN courses c ON e.course_id = c.course_id
WHERE s.student_id = 1;
