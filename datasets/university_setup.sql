
 -- UNIVERSITY DATABASE SETUP
 -- Run this file first to create the database and sample data
 -- Execution: mysql -u root -p < datasets/university_setup.sql


DROP DATABASE IF EXISTS university;
CREATE DATABASE university;
USE university;


-- DEPARTMENT TABLE

CREATE TABLE departments (
    dept_id INT PRIMARY KEY AUTO_INCREMENT,
    dept_name VARCHAR(100) NOT NULL,
    building VARCHAR(50),
    budget DECIMAL(12,2)
);

INSERT INTO departments (dept_name, building, budget) VALUES
('Computer Science', 'Johnson Hall', 1200000.00),
('Mathematics', 'Newton Building', 850000.00),
('Physics', 'Einstein Lab', 950000.00),
('English Literature', 'Shakespeare Wing', 450000.00),
('History', 'Heritage Hall', 520000.00),
('Biology', 'Darwin Center', 980000.00),
('Chemistry', 'Curie Lab', 890000.00),
('Economics', 'Smith Building', 720000.00);


 -- INSTRUCTORS TABLE

CREATE TABLE instructors (
    instructor_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    dept_id INT,
    salary DECIMAL(10,2),
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

INSERT INTO instructors (first_name, last_name, email, hire_date, dept_id, salary) VALUES
('Alan', 'Turing', 'aturing@university.edu', '2015-08-15', 1, 95000.00),
('Grace', 'Hopper', 'ghopper@university.edu', '2012-01-10', 1, 110000.00),
('Leonhard', 'Euler', 'leuler@university.edu', '2018-09-01', 2, 82000.00),
('Marie', 'Curie', 'mcurie@university.edu', '2010-03-20', 3, 105000.00),
('William', 'Shakespeare', 'wshakespeare@university.edu', '2016-11-05', 4, 72000.00),
('Charles', 'Darwin', 'cdarwin@university.edu', '2014-07-12', 6, 92000.00),
('Ada', 'Lovelace', 'alovelace@university.edu', '2019-02-18', 1, 78000.00),
('Isaac', 'Newton', 'inewton@university.edu', '2011-05-30', 3, 102000.00),
('Dmitri', 'Mendeleev', 'dmendeleev@university.edu', '2017-10-22', 7, 88000.00),
('John', 'Keynes', 'jkeynes@university.edu', '2020-04-14', 8, 76000.00);


 -- COURSES TABLE

CREATE TABLE courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_code VARCHAR(20) NOT NULL UNIQUE,
    course_name VARCHAR(200) NOT NULL,
    credits INT NOT NULL CHECK (credits BETWEEN 1 AND 6),
    instructor_id INT,
    dept_id INT,
    max_capacity INT DEFAULT 30,
    semester VARCHAR(20) DEFAULT 'Fall 2025',
    FOREIGN KEY (instructor_id) REFERENCES instructors(instructor_id),
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

INSERT INTO courses (course_code, course_name, credits, instructor_id, dept_id, max_capacity, semester) VALUES
('CS101', 'Introduction to Programming', 4, 1, 1, 50, 'Fall 2025'),
('CS201', 'Data Structures', 4, 2, 1, 40, 'Fall 2025'),
('CS301', 'Database Systems', 3, 7, 1, 35, 'Fall 2025'),
('MATH101', 'Calculus I', 4, 3, 2, 60, 'Fall 2025'),
('MATH201', 'Linear Algebra', 3, 3, 2, 45, 'Fall 2025'),
('PHY101', 'Mechanics', 4, 4, 3, 40, 'Fall 2025'),
('PHY201', 'Electromagnetism', 4, 8, 3, 35, 'Fall 2025'),
('ENG101', 'English Composition', 3, 5, 4, 50, 'Fall 2025'),
('ENG201', 'Creative Writing', 3, 5, 4, 25, 'Fall 2025'),
('HIS101', 'World History', 3, NULL, 5, 45, 'Fall 2025'),
('BIO101', 'Introduction to Biology', 4, 6, 6, 40, 'Fall 2025'),
('BIO201', 'Genetics', 4, 6, 6, 30, 'Fall 2025'),
('CHM101', 'General Chemistry', 4, 9, 7, 40, 'Fall 2025'),
('ECO101', 'Microeconomics', 3, 10, 8, 45, 'Fall 2025'),
('ECO201', 'Macroeconomics', 3, 10, 8, 40, 'Fall 2025');


 -- STUDENTS TABLE

CREATE TABLE students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(20),
    date_of_birth DATE,
    enrollment_date DATE NOT NULL,
    major VARCHAR(100),
    gpa DECIMAL(3,2) DEFAULT 0.00,
    credits_earned INT DEFAULT 0,
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

INSERT INTO students (first_name, last_name, email, phone, date_of_birth, enrollment_date, major, gpa, credits_earned, dept_id) VALUES
('Alice', 'Johnson', 'alice.johnson@university.edu', '555-0101', '2000-03-15', '2022-09-01', 'Computer Science', 3.80, 45, 1),
('Bob', 'Smith', 'bob.smith@university.edu', '555-0102', '2001-07-22', '2022-09-01', 'Mathematics', 3.50, 42, 2),
('Charlie', 'Brown', 'charlie.brown@university.edu', '555-0103', '2000-11-08', '2022-09-01', 'Physics', 3.20, 38, 3),
('Diana', 'Prince', 'diana.prince@university.edu', '555-0104', '2002-01-30', '2023-01-15', 'Computer Science', 4.00, 30, 1),
('Eve', 'Davis', 'eve.davis@university.edu', '555-0105', '2001-05-12', '2022-09-01', 'English Literature', 3.60, 50, 4),
('Frank', 'Miller', 'frank.miller@university.edu', '555-0106', '2000-09-18', '2021-09-01', 'Biology', 2.90, 60, 6),
('Grace', 'Lee', 'grace.lee@university.edu', '555-0107', '2002-04-25', '2023-09-01', 'Computer Science', 3.95, 15, 1),
('Henry', 'Wilson', 'henry.wilson@university.edu', '555-0108', '2001-08-03', '2022-09-01', 'History', 3.10, 35, 5),
('Ivy', 'Taylor', 'ivy.taylor@university.edu', '555-0109', '2000-12-20', '2021-09-01', 'Chemistry', 3.70, 70, 7),
('Jack', 'Anderson', 'jack.anderson@university.edu', '555-0110', '2002-06-14', '2023-01-15', 'Economics', 3.40, 25, 8),
('Karen', 'Thomas', 'karen.thomas@university.edu', '555-0111', '2001-02-28', '2022-09-01', 'Mathematics', 3.85, 48, 2),
('Leo', 'Garcia', 'leo.garcia@university.edu', '555-0112', '2000-10-05', '2021-09-01', 'Physics', 3.00, 65, 3),
('Mona', 'Patel', 'mona.patel@university.edu', '555-0113', '2002-07-19', '2023-09-01', 'Biology', 3.55, 12, 6),
('Nick', 'Young', 'nick.young@university.edu', '555-0114', '2001-04-11', '2022-09-01', 'Computer Science', 2.75, 40, 1),
('Olivia', 'King', 'olivia.king@university.edu', '555-0115', '2000-08-30', '2021-09-01', 'English Literature', 3.65, 72, 4),
('Peter', 'Wright', 'peter.wright@university.edu', '555-0116', '2003-01-05', '2023-09-01', 'Economics', 3.30, 10, 8),
('Quinn', 'Harris', 'quinn.harris@university.edu', '555-0117', '2001-09-14', '2022-09-01', 'Chemistry', 3.45, 44, 7),
('Rachel', 'Clark', 'rachel.clark@university.edu', '555-0118', '2002-11-22', '2023-01-15', 'History', 3.15, 22, 5),
('Sam', 'Walker', 'sam.walker@university.edu', '555-0119', '2000-06-07', '2021-09-01', 'Mathematics', 2.50, 68, 2),
('Tina', 'Hall', 'tina.hall@university.edu', '555-0120', '2003-03-30', '2023-09-01', 'Computer Science', 3.75, 8, 1);


-- ENROLLMENTS TABLE

CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enrollment_date DATE DEFAULT (CURRENT_DATE),
    grade DECIMAL(4,2),
    semester VARCHAR(20) DEFAULT 'Fall 2025',
    FOREIGN KEY (student_id) REFERENCES students(student_id) ON DELETE CASCADE,
    FOREIGN KEY (course_id) REFERENCES courses(course_id) ON DELETE CASCADE,
    UNIQUE KEY unique_enrollment (student_id, course_id)
);

INSERT INTO enrollments (student_id, course_id, grade, semester) VALUES
(1, 1, 92.50, 'Fall 2025'),  (1, 2, 88.00, 'Fall 2025'),  (1, 3, 95.00, 'Fall 2025'),
(2, 4, 78.50, 'Fall 2025'),  (2, 5, 85.00, 'Fall 2025'),  (3, 6, 72.00, 'Fall 2025'),
(3, 7, 68.50, 'Fall 2025'),  (4, 1, 98.00, 'Fall 2025'),  (4, 3, 96.50, 'Fall 2025'),
(5, 8, 91.00, 'Fall 2025'),  (5, 9, 88.50, 'Fall 2025'),  (6, 11, 65.00, 'Fall 2025'),
(6, 12, 70.50, 'Fall 2025'), (7, 1, 94.00, 'Fall 2025'),  (7, 2, 90.00, 'Fall 2025'),
(7, 3, 91.50, 'Fall 2025'), (8, 10, 76.00, 'Fall 2025'), (9, 13, 84.00, 'Fall 2025'),
(9, 5, 82.50, 'Fall 2025'), (10, 14, 79.00, 'Fall 2025'), (10, 15, 81.00, 'Fall 2025'),
(11, 4, 93.00, 'Fall 2025'), (11, 5, 90.50, 'Fall 2025'), (12, 6, 71.00, 'Fall 2025'),
(12, 7, 65.00, 'Fall 2025'), (13, 11, 82.00, 'Fall 2025'), (14, 1, 64.00, 'Fall 2025'),
(14, 2, 58.50, 'Fall 2025'), (15, 8, 92.00, 'Fall 2025'), (15, 9, 89.00, 'Fall 2025'),
(16, 14, 85.50, 'Fall 2025'), (16, 15, 78.00, 'Fall 2025'), (17, 13, 79.50, 'Fall 2025'),
(17, 5, 76.00, 'Fall 2025'), (18, 10, 70.00, 'Fall 2025'), (19, 4, 55.00, 'Fall 2025'),
(19, 5, 60.00, 'Fall 2025'), (20, 1, 88.00, 'Fall 2025'), (20, 3, 85.00, 'Fall 2025');


 -- VERIFY THE SETUP

SELECT 'Database setup complete!' AS status;
SELECT CONCAT('Departments: ', COUNT(*)) AS info FROM departments;
SELECT CONCAT('Instructors: ', COUNT(*)) AS info FROM instructors;
SELECT CONCAT('Courses: ', COUNT(*)) AS info FROM courses;
SELECT CONCAT('Students: ', COUNT(*)) AS info FROM students;
SELECT CONCAT('Enrollments: ', COUNT(*)) AS info FROM enrollments;
