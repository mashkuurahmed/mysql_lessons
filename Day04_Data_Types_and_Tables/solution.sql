=============================================================================
 DAY 4: SOLUTIONS
=============================================================================

USE university;

=============================================================================
 EXERCISE 1: UNDERSTANDING EXISTING TABLES
=============================================================================

-- Q1: Show the CREATE TABLE statement for the 'courses' table
SHOW CREATE TABLE courses;

-- Q2: Show the CREATE TABLE statement for the 'enrollments' table
SHOW CREATE TABLE enrollments;

-- Q3: Use DESCRIBE on all 6 tables
DESC departments;
DESC instructors;
DESC courses;
DESC students;
DESC enrollments;

=============================================================================
 EXERCISE 2: CREATE NEW TABLES
=============================================================================

-- Q4: Create scholarships table
CREATE TABLE scholarships (
    scholarship_id   INT PRIMARY KEY AUTO_INCREMENT,
    scholarship_name VARCHAR(100) NOT NULL UNIQUE,
    amount           DECIMAL(10,2) NOT NULL,
    min_gpa          DECIMAL(3,2) NOT NULL,
    max_awarded      INT DEFAULT 1,
    CHECK (min_gpa >= 0.00 AND min_gpa <= 4.00)
);

-- Q5: Create attendance table with foreign keys
CREATE TABLE attendance (
    attendance_id   INT PRIMARY KEY AUTO_INCREMENT,
    student_id      INT NOT NULL,
    course_id       INT NOT NULL,
    attendance_date DATE NOT NULL,
    status          ENUM('Present', 'Absent', 'Late') DEFAULT 'Present',
    FOREIGN KEY (student_id) REFERENCES students(student_id) ON DELETE CASCADE,
    FOREIGN KEY (course_id) REFERENCES courses(course_id) ON DELETE CASCADE
);

-- Q6: Create course_prerequisites table (composite primary key)
CREATE TABLE course_prerequisites (
    course_id               INT NOT NULL,
    prerequisite_course_id  INT NOT NULL,
    PRIMARY KEY (course_id, prerequisite_course_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id) ON DELETE CASCADE,
    FOREIGN KEY (prerequisite_course_id) REFERENCES courses(course_id) ON DELETE CASCADE
);

=============================================================================
 EXERCISE 3: ALTER TABLE
=============================================================================

-- Q7: Add phone_extension column to instructors
ALTER TABLE instructors
ADD COLUMN phone_extension VARCHAR(10);

-- Q8: Modify phone column in students
ALTER TABLE students
MODIFY COLUMN phone VARCHAR(30);

-- Q9: Drop phone_extension from instructors
ALTER TABLE instructors
DROP COLUMN phone_extension;

-- Q10: Add CHECK constraint to courses
ALTER TABLE courses
ADD CONSTRAINT check_capacity CHECK (max_capacity BETWEEN 5 AND 200);

=============================================================================
 EXERCISE 4: INSERT TEST DATA
=============================================================================

-- Q11: Insert a scholarship
INSERT INTO scholarships (scholarship_name, amount, min_gpa)
VALUES ('Merit Scholarship', 5000.00, 3.50);

-- Q12: Insert an attendance record
INSERT INTO attendance (student_id, course_id, attendance_date, status)
VALUES (1, 1, CURDATE(), 'Present');
