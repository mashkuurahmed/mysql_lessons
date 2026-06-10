=============================================================================
 DAY 14: SOLUTIONS
=============================================================================

USE university;

=============================================================================
 EXERCISE 1: IDENTIFY NORMAL FORM VIOLATIONS
=============================================================================

-- Q1: student_courses table
--     Violation: 2NF (partial dependency)
--     instructor_name and instructor_office depend on course_name only,
--     not on the full composite key (student_id, course_name).
--     Fix: Split into courses (course_name, instructor_name, instructor_office)
--          and enrollments (student_id, course_name, grade)

-- Q2: employees table
--     Violation: 3NF (transitive dependency)
--     dept_location depends on dept_name, not on emp_id directly.
--     Fix: Split into employees (emp_id, emp_name, dept_name)
--          and departments (dept_name, dept_location)

-- Q3: books table
--     Violation: 1NF (non-atomic values)
--     authors column contains multiple values separated by semicolons.
--     Fix: Create a separate book_authors table
--          (book_id, author_name) with one row per author per book

=============================================================================
 EXERCISE 2: NORMALIZE A TABLE
=============================================================================

-- Q4: Normalized tables design for orders:

-- CREATE TABLE customers (
--     customer_id INT PRIMARY KEY AUTO_INCREMENT,
--     customer_name VARCHAR(100) NOT NULL,
--     customer_email VARCHAR(100) UNIQUE NOT NULL,
--     customer_city VARCHAR(50)
-- );

-- CREATE TABLE products (
--     product_id INT PRIMARY KEY AUTO_INCREMENT,
--     product_name VARCHAR(100) NOT NULL,
--     product_category VARCHAR(100),
--     product_price DECIMAL(10,2) NOT NULL
-- );

-- CREATE TABLE orders (
--     order_id INT PRIMARY KEY,
--     customer_id INT NOT NULL,
--     order_date DATE NOT NULL,
--     FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
-- );

-- CREATE TABLE order_items (
--     order_item_id INT PRIMARY KEY AUTO_INCREMENT,
--     order_id INT NOT NULL,
--     product_id INT NOT NULL,
--     quantity INT NOT NULL,
--     FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE,
--     FOREIGN KEY (product_id) REFERENCES products(product_id)
-- );

-- Q5: Original table violated:
--     1NF: No, it had atomic values
--     2NF: Yes - partial dependency (product info depends on product_name,
--          customer info depends on customer_name, not on order_id alone)
--     3NF: Yes - transitive dependency (customer_city depends on
--          customer_name, not on order_id)

=============================================================================
 EXERCISE 3: DESIGN FROM SCRATCH
=============================================================================

-- Q6: Blog platform database design

-- CREATE TABLE users (
--     user_id INT PRIMARY KEY AUTO_INCREMENT,
--     username VARCHAR(50) UNIQUE NOT NULL,
--     email VARCHAR(100) UNIQUE NOT NULL,
--     password_hash VARCHAR(255) NOT NULL,
--     display_name VARCHAR(100),
--     created_at DATETIME DEFAULT CURRENT_TIMESTAMP
-- );

-- CREATE TABLE categories (
--     category_id INT PRIMARY KEY AUTO_INCREMENT,
--     name VARCHAR(100) UNIQUE NOT NULL,
--     description TEXT
-- );

-- CREATE TABLE posts (
--     post_id INT PRIMARY KEY AUTO_INCREMENT,
--     user_id INT NOT NULL,
--     category_id INT,
--     title VARCHAR(200) NOT NULL,
--     content TEXT NOT NULL,
--     published_at DATETIME,
--     created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
--     FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
--     FOREIGN KEY (category_id) REFERENCES categories(category_id)
-- );

-- CREATE TABLE comments (
--     comment_id INT PRIMARY KEY AUTO_INCREMENT,
--     post_id INT NOT NULL,
--     user_id INT NOT NULL,
--     content TEXT NOT NULL,
--     created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
--     FOREIGN KEY (post_id) REFERENCES posts(post_id) ON DELETE CASCADE,
--     FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
-- );

-- Q7: Hospital management system design

-- CREATE TABLE departments (
--     dept_id INT PRIMARY KEY AUTO_INCREMENT,
--     dept_name VARCHAR(100) NOT NULL,
--     floor INT
-- );

-- CREATE TABLE doctors (
--     doctor_id INT PRIMARY KEY AUTO_INCREMENT,
--     first_name VARCHAR(50) NOT NULL,
--     last_name VARCHAR(50) NOT NULL,
--     specialization VARCHAR(100),
--     dept_id INT,
--     phone VARCHAR(20),
--     FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
-- );

-- CREATE TABLE patients (
--     patient_id INT PRIMARY KEY AUTO_INCREMENT,
--     first_name VARCHAR(50) NOT NULL,
--     last_name VARCHAR(50) NOT NULL,
--     date_of_birth DATE,
--     phone VARCHAR(20),
--     email VARCHAR(100),
--     insurance_provider VARCHAR(100)
-- );

-- CREATE TABLE appointments (
--     appointment_id INT PRIMARY KEY AUTO_INCREMENT,
--     patient_id INT NOT NULL,
--     doctor_id INT NOT NULL,
--     appointment_date DATETIME NOT NULL,
--     status ENUM('Scheduled', 'Completed', 'Cancelled') DEFAULT 'Scheduled',
--     notes TEXT,
--     FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
--     FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id)
-- );

=============================================================================
 EXERCISE 4: ANALYZE OUR UNIVERSITY SCHEMA
=============================================================================

-- Q8: Departments table - YES, in 3NF
--     PK: dept_id
--     All columns (dept_name, building, budget) depend only on dept_id
--     No partial or transitive dependencies

-- Q9: Enrollments table
--     PK: enrollment_id
--     FK: student_id -> students, course_id -> courses
--     All columns depend only on enrollment_id
--     YES, it's in 3NF (actually it's in at least 3NF)

-- Q10: Combining students and enrollments:
--      student_id would repeat for each enrollment
--      student_name, email, etc. depend on student_id only (partial dep.)
--      Violations: 
--      2NF: partial dependency - student info depends on student_id only
--      3NF: would also have transitive dependencies
--      Redundancy: student name/email repeated for every enrollment

=============================================================================
 EXERCISE 5: DENORMALIZATION
=============================================================================

-- Q11: Add denormalized column
ALTER TABLE students ADD COLUMN total_gpa_points DECIMAL(6,2) DEFAULT 0;

UPDATE students
SET total_gpa_points = gpa * credits_earned;

-- Verify
SELECT first_name, last_name, gpa, credits_earned, total_gpa_points
FROM students;

-- Q12: Adding course_count to instructors
--      WHY: Avoid frequent JOIN queries to count courses per instructor.
--      TRADEOFF: Need to update course_count whenever courses change for
--      that instructor. Can get out of sync. Must maintain manually with
--      triggers or application logic. Prefer VIEWs or queries unless
--      performance is critical.
