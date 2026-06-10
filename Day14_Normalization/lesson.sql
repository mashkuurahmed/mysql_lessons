=============================================================================
 DAY 14: DATABASE DESIGN & NORMALIZATION
=============================================================================
 Normalization is the process of organizing data to reduce redundancy
 and improve data integrity.

USE university;

=============================================================================
 WHY NORMALIZE?
=============================================================================
 Problems with bad design:
   1. Data redundancy (same data stored multiple times)
   2. Update anomalies (update one copy, miss another)
   3. Insert anomalies (can't add data because of dependencies)
   4. Delete anomalies (deleting one thing deletes unrelated data)

=============================================================================
 UNNORMALIZED DATA (BAD DESIGN)
=============================================================================

-- Imagine a single table for everything:
CREATE TABLE bad_design (
    student_id INT,
    student_name VARCHAR(100),
    student_email VARCHAR(100),
    course_code VARCHAR(20),
    course_name VARCHAR(200),
    instructor_name VARCHAR(100),
    instructor_email VARCHAR(100),
    dept_name VARCHAR(100),
    grade DECIMAL(4,2),
    semester VARCHAR(20)
);

-- Problems:
-- Alice appears 3 times (redundant)
-- If Alice's email changes, we must update 3 rows
-- Can't add a new course without enrolling a student
-- If we delete Alice's enrollments, we lose her info

DROP TABLE bad_design;

=============================================================================
 FIRST NORMAL FORM (1NF)
=============================================================================
 Rules:
   1. Each column contains atomic (indivisible) values
   2. Each column has a unique name
   3. No duplicate rows (need a primary key)
   4. No repeating groups (each related item in its own row)

-- VIOLATION: Multiple values in one cell
-- student_id | courses
-- 1          | CS101, CS201, CS301

-- FIX: One row per course per student
-- student_id | course_code
-- 1          | CS101
-- 1          | CS201
-- 1          | CS301

-- This is exactly what our enrollments table does!

=============================================================================
 SECOND NORMAL FORM (2NF)
=============================================================================
 Rules:
   1. Must be in 1NF
   2. All non-key columns must depend on the ENTIRE primary key
      (No partial dependencies)

-- VIOLATION: Course name depends only on course_code, not on student
-- PRIMARY KEY: (student_id, course_code)
-- student_id | course_code | course_name | grade
-- 1          | CS101       | Programming | 92
-- 2          | CS101       | Programming | 85
-- course_name repeats for every enrollment - depends only on course_code

-- FIX: Split into two tables
-- enrollments: (student_id, course_code, grade)
-- courses: (course_code, course_name)

-- This is exactly our design! enrollments references courses.

=============================================================================
 THIRD NORMAL FORM (3NF)
=============================================================================
 Rules:
   1. Must be in 2NF
   2. No transitive dependencies (non-key column depends on another
      non-key column instead of the key)

-- VIOLATION: instructor_email depends on instructor_name, not on course_code
-- courses: (course_code, course_name, instructor_name, instructor_email)
-- instructor_email is transitively dependent on instructor_name

-- FIX: Split into three tables
-- courses: (course_code, course_name, instructor_id)
-- instructors: (instructor_id, instructor_name, instructor_email)

-- This is exactly our design!

=============================================================================
 OUR UNIVERSITY DESIGN (3NF COMPLIANT)
=============================================================================

-- Let's verify our schema is in 3NF:

-- departments (dept_id, dept_name, building, budget)
--   PK: dept_id
--   All columns depend on dept_id only

-- instructors (instructor_id, first_name, last_name, email, hire_date, dept_id, salary)
--   PK: instructor_id
--   FK: dept_id -> departments
--   All columns depend on instructor_id only

-- courses (course_id, course_code, course_name, credits, instructor_id, dept_id, ...)
--   PK: course_id
--   FK: instructor_id -> instructors, dept_id -> departments
--   All columns depend on course_id only

-- students (student_id, first_name, last_name, email, ...)
--   PK: student_id
--   FK: dept_id -> departments
--   All columns depend on student_id only

-- enrollments (enrollment_id, student_id, course_id, grade, ...)
--   PK: enrollment_id
--   FK: student_id -> students, course_id -> courses
--   All columns depend on enrollment_id only

=============================================================================
 BEYOND 3NF
=============================================================================
   BCNF (Boyce-Codd NF): Stricter version of 3NF
   4NF: Handles multi-valued dependencies
   5NF: Handles join dependencies

 For most real-world applications, 3NF is sufficient.
 Sometimes we DENORMALIZE (intentionally break rules) for performance.

=============================================================================
 DENORMALIZATION (WHEN TO BREAK THE RULES)
=============================================================================
 Sometimes we add redundancy for performance reasons:

 -- Example: Storing student_count directly in departments table
 ALTER TABLE departments ADD COLUMN student_count INT DEFAULT 0;

 -- Then update it periodically
 UPDATE departments d
 SET student_count = (
     SELECT COUNT(*) FROM students s WHERE s.dept_id = d.dept_id
 );

 -- This avoids frequent JOINs for dashboard displays.
 -- But now we must keep it in sync!

=============================================================================
 PRACTICE: NORMALIZE A BAD TABLE
=============================================================================

-- Here's a denormalized table. Let's normalize it.

CREATE TABLE orders_bad (
    order_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    customer_email VARCHAR(100),
    customer_address VARCHAR(200),
    product_name VARCHAR(100),
    product_price DECIMAL(10,2),
    quantity INT,
    order_date DATE
);

-- Problems?
-- Customer info repeats for every order
-- Product info repeats for every order
-- If customer changes address, must update all their orders

-- Normalized design:
-- customers: (customer_id, customer_name, customer_email, customer_address)
-- products: (product_id, product_name, product_price)
-- orders: (order_id, customer_id, order_date)
-- order_items: (order_item_id, order_id, product_id, quantity)

DROP TABLE orders_bad;

=============================================================================
 DESIGNING A NEW TABLE - BEST PRACTICES
=============================================================================
 1. Identify entities (nouns) -> tables
 2. Identify attributes -> columns
 3. Identify relationships -> foreign keys
 4. Choose primary keys
 5. Apply normalization (up to 3NF)
 6. Add constraints NOT NULL, CHECK, UNIQUE, etc.
 7. Add indexes for performance

-- Example: Design a library system
-- Entities: Books, Members, Loans, Categories

-- CREATE TABLE categories (
--     category_id INT PRIMARY KEY AUTO_INCREMENT,
--     name VARCHAR(100) NOT NULL
-- );

-- CREATE TABLE books (
--     book_id INT PRIMARY KEY AUTO_INCREMENT,
--     title VARCHAR(200) NOT NULL,
--     author VARCHAR(100),
--     isbn VARCHAR(20) UNIQUE,
--     category_id INT,
--     FOREIGN KEY (category_id) REFERENCES categories(category_id)
-- );

-- CREATE TABLE members (
--     member_id INT PRIMARY KEY AUTO_INCREMENT,
--     first_name VARCHAR(50),
--     last_name VARCHAR(50),
--     email VARCHAR(100) UNIQUE
-- );

-- CREATE TABLE loans (
--     loan_id INT PRIMARY KEY AUTO_INCREMENT,
--     book_id INT NOT NULL,
--     member_id INT NOT NULL,
--     loan_date DATE DEFAULT (CURRENT_DATE),
--     return_date DATE,
--     FOREIGN KEY (book_id) REFERENCES books(book_id),
--     FOREIGN KEY (member_id) REFERENCES members(member_id)
-- );

=============================================================================
 PRACTICE QUERIES
=============================================================================

-- 1. Identify which normal form a given table is in
-- 2. Normalize a denormalized table
-- 3. Design a new schema from scratch (e.g., a library)
-- 4. Explain why our university schema is in 3NF
-- 5. Add a denormalized column and discuss tradeoffs
