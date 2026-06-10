=============================================================================
 DAY 5: EXERCISE - INSERT, UPDATE, DELETE
=============================================================================

USE university;

=============================================================================
 EXERCISE 1: INSERT
=============================================================================

-- Q1: Insert a new department: 'Psychology' in 'Freud Building'
--     with a budget of $600,000.00



-- Q2: Insert a new instructor for the Psychology department
--     First name: 'Sigmund', Last name: 'Freud'
--     Email: 'sfreud@university.edu'
--     Hire date: 2025-01-15
--     Dept_id: (use the dept_id from your insert above, likely 9)



-- Q3: Insert a new course for Psychology:
--     Code: 'PSY101', Name: 'Introduction to Psychology'
--     3 credits, instructor_id for Freud, dept_id 9
--     Capacity: 50, Semester: 'Spring 2026'



-- Q4: Insert 3 new students at once:
--     ('Wendy', 'Adams', 'wadams@uni.edu', '2025-09-01', 'Psychology', 9)
--     ('Xavier', 'Park', 'xpark@uni.edu', '2025-09-01', 'Psychology', 9)
--     ('Yara', 'Singh', 'ysingh@uni.edu', '2025-09-01', 'Psychology', 9)
--     Add phone and date_of_birth as NULL for now



=============================================================================
 EXERCISE 2: UPDATE
=============================================================================

-- Q5: Update the budget of the 'Physics' department to $1,200,000



-- Q6: Give all Mathematics instructors a 7.5% salary increase



-- Q7: Change the course name of 'CS101' to 'Intro to Programming (Python)'



-- Q8: Update the GPA of all Computer Science students by adding 0.2
--     (but cap it at 4.0 - use LEAST function: LEAST(gpa + 0.2, 4.0))



=============================================================================
 EXERCISE 3: DELETE
=============================================================================

-- Q9: Delete the student 'Yara Singh' (use student_id if you know it,
--     or use WHERE first_name = 'Yara' AND last_name = 'Singh')



-- Q10: Delete all enrollments where the grade is less than 60



=============================================================================
 EXERCISE 4: COMBINING OPERATIONS
=============================================================================

-- Q11: Update the credits_earned for student_id 1 to 60,
--      then check the result



-- Q12: Insert a new enrollment for student_id 1 in course_id 3
--      with grade = 97.00, then update the student's GPA to 3.90
--      (Note: insert into enrollments first, then update students)


