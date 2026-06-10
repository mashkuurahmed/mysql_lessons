=============================================================================
 DAY 14: EXERCISE - DATABASE DESIGN & NORMALIZATION
=============================================================================

USE university;

=============================================================================
 EXERCISE 1: IDENTIFY NORMAL FORM VIOLATIONS
=============================================================================

-- For each table design below, identify which normal form is violated
-- and how to fix it.

-- Q1: This table stores student course information:
--     CREATE TABLE student_courses (
--         student_id INT,
--         course_name VARCHAR(200),
--         instructor_name VARCHAR(100),
--         instructor_office VARCHAR(50),
--         grade DECIMAL(4,2)
--     );
--     PRIMARY KEY: (student_id, course_name)
--
--     What normal form violation exists?
--     Write your answer as a comment



-- Q2: This table stores employee information:
--     CREATE TABLE employees (
--         emp_id INT PRIMARY KEY,
--         emp_name VARCHAR(100),
--         dept_name VARCHAR(100),
--         dept_location VARCHAR(100)
--     );
--
--     What normal form violation exists?
--     Write your answer as a comment



-- Q3: This table stores book information:
--     CREATE TABLE books (
--         book_id INT PRIMARY KEY,
--         title VARCHAR(200),
--         authors VARCHAR(500)  -- e.g., 'Smith, John; Doe, Jane'
--     );
--
--     What normal form violation exists?
--     Write your answer as a comment



=============================================================================
 EXERCISE 2: NORMALIZE A TABLE
=============================================================================

-- Given this denormalized table:
-- CREATE TABLE orders (
--     order_id INT,
--     customer_name VARCHAR(100),
--     customer_email VARCHAR(100),
--     customer_city VARCHAR(50),
--     product_name VARCHAR(100),
--     product_category VARCHAR(100),
--     product_price DECIMAL(10,2),
--     quantity INT,
--     order_date DATE
-- );
-- PRIMARY KEY: (order_id, product_name)

-- Q4: Design the normalized tables (don't actually create them,
--      write CREATE TABLE statements as comments)

-- Your answer here:


-- Q5: What normal form(s) was the original table violating?



=============================================================================
 EXERCISE 3: DESIGN FROM SCRATCH
=============================================================================

-- Q6: Design a database for a BLOG platform
--     Entities: Users, Posts, Comments, Categories
--     Think about columns, primary keys, foreign keys, and constraints
--     Write the CREATE TABLE statements



-- Q7: Design a database for a HOSPITAL management system
--     Entities: Patients, Doctors, Appointments, Departments
--     Include appropriate columns, keys, and relationships



=============================================================================
 EXERCISE 4: ANALYZE OUR UNIVERSITY SCHEMA
=============================================================================

-- Q8: Look at the departments table. Is it in 3NF? Why?



-- Q9: Look at the enrollments table. What is its primary key?
--      What foreign keys does it have?
--      Is it in 3NF?



-- Q10: What would happen if we combined the students and enrollments
--       tables into one table? What normal form violations would occur?



=============================================================================
 EXERCISE 5: DENORMALIZATION
=============================================================================

-- Q11: Add a column 'total_gpa_points' to the students table
--      that stores gpa * credits_earned (denormalized for performance)
--      Write the ALTER TABLE and UPDATE statements



-- Q12: Discuss: why might you want to add a 'course_count' column
--      to the instructors table? What's the tradeoff?
--      Write your answer as a comment
