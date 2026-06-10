=============================================================================
 DAY 16: CAPSTONE PROJECT - UNIVERSITY DATA ANALYSIS
=============================================================================
 Congratulations on making it this far! This capstone project ties
 together everything you've learned: SELECT, WHERE, JOINs, subqueries,
 aggregation, window functions, views, CTEs, and more.

 You'll analyze the university database and answer real-world questions
 that a university administrator might ask.

=============================================================================
 SETUP
=============================================================================

-- Make sure you're using the university database
USE university;

-- Refresh your data if needed:
-- mysql -u root -p < datasets/university_setup.sql

=============================================================================
 PART 1: BASIC REPORTING (Days 1-3)
=============================================================================

-- Q1: List all students, sorted by GPA descending.
--     Include: student_id, first_name, last_name, major, gpa



-- Q2: Show the top 5 highest-paid instructors with
--     their departments



-- Q3: List all unique department/building combinations



=============================================================================
 PART 2: FILTERING & FUNCTIONS (Days 4-6)
=============================================================================

-- Q4: Find all students who:
--     - Have a GPA between 3.0 and 3.8
--     - Are NOT Computer Science majors
--     - Enrolled in 2022
--     Show: first_name, last_name, major, gpa, enrollment_date
--     Sort by GPA descending



-- Q5: Create a full name column and email domain for each student
--     Show: full_name, email, email_domain (everything after @)



-- Q6: Calculate each student's age as of today
--     Show: first_name, last_name, date_of_birth, age_in_years
--     Only show students with a known date_of_birth



=============================================================================
 PART 3: AGGREGATION & GROUPING (Day 7)
=============================================================================

-- Q7: For EACH major, find:
--     - Number of students
--     - Average GPA (rounded to 2 decimal places)
--     - Highest GPA
--     - Lowest GPA
--     Sort by average GPA descending



-- Q8: Find departments where the total instructor salary
--     exceeds $150,000
--     Show: dept_name, total_salary, instructor_count



-- Q9: For each course, find the average grade
--     Only show courses with at least 2 enrollments
--     Sort by average grade descending
--     Show: course_code, course_name, avg_grade, enrollment_count



=============================================================================
 PART 4: JOINS (Days 8-9)
=============================================================================

-- Q10: Show a complete list of all students and their enrollments:
--      Include students with NO enrollments
--      Show: student_name, course_code, course_name, grade
--      Sort by student last name



-- Q11: Find students who are taking courses OUTSIDE their own
--      department. Show:
--      student_name, student_major, course_code, course_dept_name



-- Q12: For each instructor, show:
--      - Their department name
--      - How many courses they teach
--      - Their salary
--      Include instructors with 0 courses
--      Sort by course count descending



=============================================================================
 PART 5: SUBQUERIES (Day 10)
=============================================================================

-- Q13: Find students whose GPA is higher than the average GPA
--      of their OWN major (correlated subquery)
--      Show: first_name, last_name, major, gpa



-- Q14: Find the course(s) with the HIGHEST number of enrollments
--      Show: course_code, course_name, enrollment_count



-- Q15: Find instructors who earn MORE than the average salary
--      of their department
--      Show: instructor_name, dept_name, salary, dept_avg_salary



=============================================================================
 PART 6: WINDOW FUNCTIONS (Day 12)
=============================================================================

-- Q16: Rank all students within their major by GPA
--      Show: major, first_name, last_name, gpa, rank_in_major
--      Use DENSE_RANK to handle ties



-- Q17: Show running total of salaries per department
--      ordered by salary descending within each department
--      Show: dept_name, instructor_name, salary, dept_running_total



-- Q18: Show each enrollment with:
--      - The student's average grade across all courses
--      - The course's average grade across all students
--      - How far the student's grade is from the course average
--      Show: student_name, course_code, grade, student_avg, course_avg, diff



=============================================================================
 PART 7: CTEs & VIEWS (Day 13)
=============================================================================

-- Q19: Use a CTE to find departments with above-average budgets.
--      Then show all instructors in those departments.
--      Show: dept_name, budget, instructor_name, salary



-- Q20: Create a VIEW called 'student_performance' that shows:
--      student_id, student_name, major, gpa,
--      courses_taken (count), avg_grade (from enrollments)
--      Then query this view to find students with:
--      - GPA > 3.0
--      - At least 2 courses taken
--      - Average grade above 85
--      (Tip: use LEFT JOIN to include students with no enrollments)



-- Q21: Multi-step analysis using multiple CTEs:
--      Step 1: Calculate each student's average grade
--      Step 2: Find the overall average of those averages
--      Step 3: Show students above the overall average
--      Show: student_name, avg_grade, overall_avg, diff



=============================================================================
 PART 8: DESIGN & OPTIMIZATION (Days 14-15)
=============================================================================

-- Q22: Add an index to the enrollments table to speed up
--      queries filtering by grade. Analyze before and after.



-- Q23: Design a normalized schema for a SIMPLE GRADE BOOK
--      system with these requirements:
--      - Teachers can create assignments
--      - Students submit assignments
--      - Teachers grade submissions
--      - An assignment has: title, max_points, due_date
--      - A submission has: student, assignment, grade, submitted_date
--      Write the CREATE TABLE statements with appropriate constraints.

--      Write your answer here (as CREATE TABLE statements):



=============================================================================
 PART 9: FREE-FORM ANALYSIS (Open-ended)
=============================================================================

-- Q24: Write a query that answers ANY of these questions
--      (or come up with your own!):
--      a. Which department has the best-performing students?
--      b. Is there a correlation between instructor salary and
--         student performance?
--      c. Which courses are over/under capacity?
--      d. What's the semester with the most courses offered?

--      Your query:

