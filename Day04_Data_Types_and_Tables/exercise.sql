=============================================================================
 DAY 4: EXERCISE - DATA TYPES & CREATE TABLE
=============================================================================

USE university;

=============================================================================
 EXERCISE 1: UNDERSTANDING EXISTING TABLES
=============================================================================

-- Q1: Show the CREATE TABLE statement for the 'courses' table
--     Look at the data types and constraints used



-- Q2: Show the CREATE TABLE statement for the 'enrollments' table
--     Notice the FOREIGN KEY constraints



-- Q3: Use DESCRIBE on all 6 tables in the university database
--     (departments, instructors, courses, students, enrollments)



=============================================================================
 EXERCISE 2: CREATE NEW TABLES
=============================================================================

-- Q4: Create a table called 'scholarships' with:
--     - scholarship_id (INT, primary key, auto-increment)
--     - scholarship_name (VARCHAR up to 100, not null, unique)
--     - amount (DECIMAL 10,2, not null)
--     - min_gpa (DECIMAL 3,2, not null)
--     - max_awarded (INT, default 1)
--     - CHECK that min_gpa is between 0.00 and 4.00



-- Q5: Create a table called 'attendance' with:
--     - attendance_id (INT, primary key, auto-increment)
--     - student_id (INT, not null)
--     - course_id (INT, not null)
--     - attendance_date (DATE, not null)
--     - status (ENUM: 'Present', 'Absent', 'Late', default 'Present')
--     - Add foreign keys referencing students and courses tables



-- Q6: Create a table called 'course_prerequisites' with:
--     - course_id (INT, not null)
--     - prerequisite_course_id (INT, not null)
--     - PRIMARY KEY on (course_id, prerequisite_course_id)
--     - Both should be foreign keys referencing courses table



=============================================================================
 EXERCISE 3: ALTER TABLE
=============================================================================

-- Q7: Add a column 'phone_extension' (VARCHAR 10) to the instructors table



-- Q8: Modify the 'phone' column in students table to be VARCHAR(30)



-- Q9: Drop the 'phone_extension' column from instructors table



-- Q10: Add a CHECK constraint to the courses table so that
--      max_capacity must be between 5 and 200



=============================================================================
 EXERCISE 4: INSERT TEST DATA
=============================================================================

-- Q11: Insert a scholarship record
--      Name: 'Merit Scholarship', Amount: 5000.00, Min GPA: 3.50



-- Q12: Insert an attendance record for student_id 1 in course_id 1
--      with status 'Present' for today's date (use CURDATE())


