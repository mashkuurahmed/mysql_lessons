=============================================================================
 DAY 5: CRUD OPERATIONS - INSERT, UPDATE, DELETE
=============================================================================
 CRUD = Create, Read, Update, Delete - the four basic database operations.

USE university;

=============================================================================
 INSERT - ADDING NEW ROWS
=============================================================================

-- Insert a single row (specifying columns)
INSERT INTO students (first_name, last_name, email, phone, date_of_birth, enrollment_date, major, gpa, credits_earned, dept_id)
VALUES ('Uma', 'Chen', 'uma.chen@university.edu', '555-0121', '2002-09-15', '2025-01-15', 'Computer Science', 3.60, 0, 1);

-- Insert without specifying columns (must provide ALL columns in order)
-- Not recommended - it's error-prone
INSERT INTO students
VALUES (NULL, 'Victor', 'Nguyen', 'victor.nguyen@university.edu', '555-0122',
        '2001-12-01', '2025-01-15', 'Biology', 3.20, 0, 6);

-- Insert multiple rows at once
INSERT INTO courses (course_code, course_name, credits, instructor_id, dept_id, max_capacity, semester)
VALUES
    ('CS401', 'Machine Learning', 4, 2, 1, 30, 'Spring 2026'),
    ('MATH301', 'Statistics', 3, 3, 2, 35, 'Spring 2026'),
    ('PHY301', 'Quantum Physics', 4, 8, 3, 25, 'Spring 2026');

-- Insert with DEFAULT values
INSERT INTO scholarships (scholarship_name, amount, min_gpa)
VALUES ('Dean\'s List Award', 2500.00, 3.70);
-- Note: the single quote in "Dean's" is escaped with a backslash

-- Alternative: use double quotes (if sql_mode allows)
INSERT INTO scholarships (scholarship_name, amount, min_gpa)
VALUES ('Presidents Honor Roll', 3000.00, 3.80);

-- Insert from SELECT (copy data from another table)
CREATE TABLE top_students LIKE students;
INSERT INTO top_students
SELECT * FROM students WHERE gpa >= 3.8;
SELECT * FROM top_students;
DROP TABLE top_students;

=============================================================================
 INSERT IGNORE - SKIP ERRORS
=============================================================================
 INSERT IGNORE skips rows that would cause errors (like duplicate keys).

-- Try inserting a duplicate email - this will fail
INSERT INTO students (first_name, last_name, email, enrollment_date)
VALUES ('Zara', 'Kim', 'alice.johnson@university.edu', '2025-01-15');
-- Error: Duplicate entry 'alice.johnson@university.edu'

-- With INSERT IGNORE, the error is skipped
INSERT IGNORE INTO students (first_name, last_name, email, enrollment_date)
VALUES ('Zara', 'Kim', 'alice.johnson@university.edu', '2025-01-15');
-- Query OK, 0 rows affected (warning: duplicate)

=============================================================================
 ON DUPLICATE KEY UPDATE
=============================================================================
 If a duplicate key is found, update the existing row instead.

INSERT INTO students (first_name, last_name, email, enrollment_date)
VALUES ('Uma', 'Chen', 'uma.chen@university.edu', '2025-09-01')
ON DUPLICATE KEY UPDATE
    enrollment_date = VALUES(enrollment_date),
    last_name = VALUES(last_name);

=============================================================================
 UPDATE - MODIFYING EXISTING ROWS
=============================================================================
 WARNING: Always use WHERE with UPDATE unless you want to update ALL rows!

-- Update a single column for a specific student
UPDATE students
SET phone = '555-9999'
WHERE student_id = 1;

-- Update multiple columns
UPDATE courses
SET max_capacity = 45, credits = 4
WHERE course_code = 'CS101';

-- Update with an expression
UPDATE instructors
SET salary = salary * 1.05
WHERE dept_id = 1;
-- 5% raise for Computer Science instructors

-- Check the update
SELECT first_name, last_name, salary
FROM instructors
WHERE dept_id = 1;

-- Update all rows (use with extreme caution!)
UPDATE students
SET credits_earned = 0;
-- This resets credits for ALL students!

-- Rollback if you haven't committed (if using transactions)
-- For now, let's fix it:
UPDATE students
SET credits_earned = 45 WHERE student_id = 1;
UPDATE students
SET credits_earned = 42 WHERE student_id = 2;
-- (We'll re-run the setup later to restore data)

=============================================================================
 DELETE - REMOVING ROWS
=============================================================================
 WARNING: Always use WHERE with DELETE unless you want to delete ALL rows!

-- Delete a specific student
DELETE FROM students
WHERE student_id = 21;  -- Uma Chen (added earlier)
-- Note: If other tables reference this student, the FK constraint may block it

-- Delete with multiple conditions
DELETE FROM enrollments
WHERE grade < 60 AND semester = 'Fall 2025';

-- Delete all rows (keeps table structure)
DELETE FROM scholarships;
-- or: TRUNCATE TABLE scholarships;

-- TRUNCATE is faster than DELETE with no WHERE
-- DELETE = logs each row, can be rolled back with transactions
-- TRUNCATE = removes all rows at once, cannot be rolled back

=============================================================================
 SAFETY PRACTICES
=============================================================================
 Before running UPDATE or DELETE:
   1. SELECT first to see which rows will be affected:
      SELECT * FROM students WHERE last_name = 'Chen';

   2. Then run the UPDATE/DELETE with the same WHERE:
      DELETE FROM students WHERE last_name = 'Chen';

   3. Use transactions for safety:
      START TRANSACTION;
      DELETE FROM students WHERE student_id = 22;
      -- If mistake: ROLLBACK;
      -- If correct: COMMIT;

=============================================================================
 PRACTICE QUERIES
=============================================================================

-- 1. Insert a new department: 'Psychology' in 'Freud Building' with $600,000 budget
-- 2. Add a new instructor for the Psychology department
-- 3. Update all Biology courses to have 5 credits
-- 4. Give all instructors hired before 2015 a 10% salary increase
-- 5. Delete students who have a GPA below 2.0 (none currently, but practice the syntax)
-- 6. Insert 3 new students at once using a single INSERT statement
