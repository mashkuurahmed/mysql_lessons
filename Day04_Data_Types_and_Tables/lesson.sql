=============================================================================
 DAY 4: DATA TYPES & CREATE TABLE
=============================================================================

USE university;

=============================================================================
 MYSQL COMMON DATA TYPES
=============================================================================

 NUMERIC TYPES
   INT           Whole numbers (-2B to 2B)           e.g., 42, -5
   BIGINT        Large whole numbers                 e.g., 9999999999
   DECIMAL(p,s)  Exact decimal numbers               e.g., DECIMAL(10,2) = 12345678.90
   FLOAT / DOUBLE Approximate floating point
   TINYINT       Very small int (0-255 or -128-127)  e.g., used for booleans

 STRING TYPES
   VARCHAR(n)    Variable-length string (max n)      e.g., VARCHAR(100)
   CHAR(n)       Fixed-length string                 e.g., CHAR(10) always uses 10
   TEXT          Large text (up to 65KB)
   ENUM('a','b') One value from a predefined list

 DATE/TIME TYPES
   DATE          YYYY-MM-DD                          e.g., 2025-09-01
   TIME          HH:MM:SS                            e.g., 14:30:00
   DATETIME      YYYY-MM-DD HH:MM:SS                 e.g., 2025-09-01 14:30:00
   TIMESTAMP     Like DATETIME but timezone-aware
   YEAR          YYYY                                e.g., 2025

 OTHER
   BOOLEAN       Actually TINYINT(1): 0 = false, 1 = true
   BLOB          Binary large objects (images, files)

=============================================================================
 CREATE TABLE - MAKING YOUR OWN TABLES
=============================================================================

 Syntax:
   CREATE TABLE table_name (
       column_name data_type constraints,
       column_name data_type constraints,
       ...
   );

-- Example: Creating a simple table
CREATE TABLE example_students (
    id INT,
    name VARCHAR(100),
    age INT,
    enrolled_date DATE
);

-- Drop the example table (we won't need it)
DROP TABLE example_students;

=============================================================================
 CONSTRAINTS - RULES FOR YOUR DATA
=============================================================================
   PRIMARY KEY   Uniquely identifies each row (unique + not null)
   NOT NULL      Column cannot be empty
   UNIQUE        All values in this column must be different
   DEFAULT       Sets a default value if none is provided
   AUTO_INCREMENT Automatically generates sequential numbers
   CHECK         Validates data meets a condition
   FOREIGN KEY   Links to a column in another table

-- Creating a table with constraints
CREATE TABLE study_groups (
    group_id    INT PRIMARY KEY AUTO_INCREMENT,
    group_name  VARCHAR(50) NOT NULL UNIQUE,
    max_size    INT NOT NULL DEFAULT 10,
    room_number VARCHAR(20),
    created_at  DATETIME DEFAULT CURRENT_TIMESTAMP,
    is_active   BOOLEAN DEFAULT TRUE,
    CHECK (max_size BETWEEN 1 AND 50)
);

-- Insert some data
INSERT INTO study_groups (group_name, max_size, room_number)
VALUES ('SQL Basics', 15, 'Room 101'),
       ('Advanced Python', 8, 'Room 202');

-- View the data
SELECT * FROM study_groups;

-- Clean up
DROP TABLE study_groups;

=============================================================================
 PRIMARY KEY VS FOREIGN KEY
=============================================================================

 PRIMARY KEY:
   - Uniquely identifies each row in a table
   - Cannot be NULL
   - Auto-increment is common for integer PKs

 FOREIGN KEY:
   - Links a column to a PRIMARY KEY in another table
   - Ensures referential integrity (no orphaned records)
   - Can be NULL (optional relationship)
   - ON DELETE CASCADE: delete child rows when parent is deleted

 Example from our university schema:
   students.dept_id  -->  departments.dept_id  (Foreign Key -> Primary Key)
   courses.instructor_id --> instructors.instructor_id

=============================================================================
 ALTER TABLE - MODIFYING EXISTING TABLES
=============================================================================

-- Add a new column
ALTER TABLE students
ADD COLUMN middle_name VARCHAR(50) AFTER first_name;

-- Modify a column's data type
ALTER TABLE students
MODIFY COLUMN phone VARCHAR(25);

-- Add a constraint
ALTER TABLE students
ADD CONSTRAINT unique_email UNIQUE (email);

-- Drop a column
ALTER TABLE students
DROP COLUMN middle_name;

-- Rename a table
RENAME TABLE students TO student_records;
RENAME TABLE student_records TO students;

=============================================================================
 DROP TABLE - REMOVING TABLES
=============================================================================
 Be careful! DROP TABLE permanently deletes the table and its data.

 DROP TABLE table_name;            -- Deletes the table
 DROP TABLE IF EXISTS table_name;  -- Safer: only drops if it exists
 TRUNCATE TABLE table_name;        -- Deletes all data but keeps the table

=============================================================================
 SEEING TABLE INFORMATION
=============================================================================

-- Show table structure
DESC students;

-- Show CREATE TABLE statement that made it
SHOW CREATE TABLE students;

-- Show all tables in the database
SHOW TABLES;

=============================================================================
 PRACTICE QUERIES
=============================================================================

-- 1. Look at the SHOW CREATE TABLE output for 'students'
-- 2. Create a new table called 'scholarships' with: id, name, amount, min_gpa
-- 3. Add a CHECK constraint so min_gpa must be between 0.0 and 4.0
-- 4. Alter the courses table to add a column 'exam_date' of type DATE
-- 5. Drop the 'exam_date' column you just added
