=============================================================================
 DAY 9: EXERCISE - ADVANCED JOINS
=============================================================================

USE university;

=============================================================================
 EXERCISE 1: LEFT JOIN
=============================================================================

-- Q1: Show all departments and count their courses
--     Include departments with 0 courses
--     Display: dept_name, course_count



-- Q2: Find instructors who are NOT assigned to any course
--     Display: instructor full name



-- Q3: List all courses with their instructor names
--     Include courses without an instructor (show NULL)
--     Display: course_code, course_name, instructor



-- Q4: Show all students and count their enrollments
--     Include students with 0 enrollments
--     Display: student full name, enrollment_count
--     Sort by enrollment_count descending



=============================================================================
 EXERCISE 2: FINDING MISSING DATA
=============================================================================

-- Q5: Find courses that have NO enrollments
--     Display: course_code, course_name



-- Q6: Find departments that have NO courses
--     Display: dept_name



-- Q7: Find students who are NOT enrolled in any courses
--     Display: student full name, major



-- Q8: Find instructors with NO courses and departments with NO instructors



=============================================================================
 EXERCISE 3: SELF JOIN
=============================================================================

-- Q9: Pair students who have the same major
--     Display: student1, student2, major
--     Avoid duplicate pairs and self-pairing



-- Q10: Pair courses with the same number of credits
--      Display: course_1, course_2, credits
--      Avoid duplicates



-- Q11: Pair instructors who were hired in the same year
--      Display: instructor1, instructor2, hire_year
--      Extract year from hire_date



=============================================================================
 EXERCISE 4: MULTI-TABLE JOINS & ANALYSIS
=============================================================================

-- Q12: For each student, show their department name and
--      the departments of the courses they're taking
--      Display: student name, student_dept, course_code, course_dept



-- Q13: Show a complete report with:
--      Student name, course code, course name, grade,
--      instructor name, course department
--      Only for grades >= 85
--      Sort by grade descending



-- Q14: Show departments that have both courses AND instructors
--      Display: dept_name, course_count, instructor_count



-- Q15: For each instructor, show:
--      - Their name
--      - How many courses they teach
--      - Their department name
--      Include instructors with 0 courses
--      Sort by course_count descending
