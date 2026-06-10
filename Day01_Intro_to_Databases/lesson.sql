=============================================================================
 DAY 1: INTRODUCTION TO DATABASES & MYSQL
=============================================================================

=============================================================================
 WHAT IS A DATABASE?
=============================================================================
 A database is an organized collection of data that can be easily accessed,
 managed, and updated. A Relational Database Management System (RDBMS) like
 MySQL stores data in tables (like spreadsheets) with rows and columns.

 Key concepts:
   - Table:  A collection of related data (e.g., students, courses)
   - Row:    A single record in a table (e.g., one student)
   - Column: A single attribute of a record (e.g., student name)
   - Primary Key: A unique identifier for each row
   - Foreign Key: Links tables together

=============================================================================
 CONNECTING TO MYSQL
=============================================================================
 Open your terminal (Command Prompt, PowerShell, or terminal) and type:

   mysql -u root -p

 You will be prompted for your MySQL root password.
 Once connected, you'll see the mysql> prompt.

=============================================================================
 EXPLORING DATABASES
=============================================================================

-- Show all databases on the server
SHOW DATABASES;

-- Select (use) a specific database
USE university;

-- Show all tables in the current database
SHOW TABLES;

-- Show the structure of a specific table (columns, types, keys)
DESCRIBE students;
-- or use the shorthand: DESC students;

=============================================================================
 THE SELECT STATEMENT - YOUR FIRST QUERY
=============================================================================
 SELECT retrieves data from a table. It is the most common SQL command.

-- Select all columns from a table (using asterisk *)
SELECT * FROM departments;

-- Select specific columns
SELECT dept_name, building FROM departments;

-- Select with a simple calculation
SELECT 1 + 1 AS result;

-- Select current date/time
SELECT NOW() AS current_datetime;
SELECT CURDATE() AS today;
SELECT VERSION() AS mysql_version;

=============================================================================
 COMMENTS IN SQL
=============================================================================
 --  Two dashes for single-line comments
 #   Hash symbol also works (MySQL-specific)
 /*  Multi-line comments
     work like this */

=============================================================================
 KEYWORDS & CASE SENSITIVITY
=============================================================================
 SQL keywords like SELECT, FROM, WHERE are case-insensitive:
   select * from students;
   SELECT * FROM STUDENTS;
 Both work. Convention is to write keywords in UPPERCASE for readability.

=============================================================================
 PRACTICE QUERIES
=============================================================================

-- 1. List all databases on your server
-- 2. Select the university database
-- 3. Show all tables in university
-- 4. Describe the courses table
-- 5. Select all data from the instructors table
-- 6. Select only first_name and last_name from students
-- 7. Display your MySQL version
-- 8. Show the current date and time
