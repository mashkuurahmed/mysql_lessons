=============================================================================
 DAY 11: EXERCISE - SET OPERATIONS & ADVANCED FILTERING
=============================================================================

USE university;

=============================================================================
 EXERCISE 1: UNION
=============================================================================

-- Q1: Use UNION to list all unique first names
--     from both students and instructors
--     Include a 'type' column ('Student' or 'Instructor')



-- Q2: Use UNION ALL to list all last names from students
--     in Computer Science and Mathematics (include duplicates)
--     Column name: 'cs_students' for first query, 'math_students' for second



-- Q3: Create a combined directory of all people in the university
--     Include: first_name, last_name, email, role ('Student' or 'Instructor')
--     Use UNION, order by last_name



=============================================================================
 EXERCISE 2: IN OPERATOR
=============================================================================

-- Q4: Find students whose major is in this list:
--     'Computer Science', 'Mathematics', 'Physics'
--     Display: first_name, last_name, major



-- Q5: Find courses with course_id in (1, 3, 5, 7, 9)
--     Display: course_code, course_name



-- Q6: Find students whose major is NOT in this list:
--     'History', 'English Literature'
--     Display: first_name, last_name, major



=============================================================================
 EXERCISE 3: BETWEEN
=============================================================================

-- Q7: Find students with GPA between 3.0 and 3.7 (inclusive)
--     Display: first_name, last_name, gpa



-- Q8: Find instructors hired between 2014 and 2018 (inclusive)
--     Display: first_name, last_name, hire_date



-- Q9: Find courses with credits between 3 and 4 (inclusive)
--     Display: course_code, course_name, credits



-- Q10: Find students who enrolled between '2022-09-01' and '2023-01-15'
--      Display: first_name, last_name, enrollment_date



=============================================================================
 EXERCISE 4: LIKE & NULL
=============================================================================

-- Q11: Find students whose first name starts with 'A', 'B', or 'C'
--      Display: first_name, last_name
--      Hint: use LIKE with OR, or use LEFT() function



-- Q12: Find instructors whose email contains 'love' or 'tur'
--      Display: first_name, last_name, email



-- Q13: Find students whose last name is exactly 5 letters long
--      (Hint: use LIKE with underscores)



-- Q14: Find courses that have a NULL instructor_id (no instructor assigned)
--      Display: course_code, course_name



-- Q15: Find students who have a phone number on file (NOT NULL)
--      Display: first_name, last_name, phone



=============================================================================
 EXERCISE 5: COMBINED CHALLENGES
=============================================================================

-- Q16: Find all Computer Science students with GPA between 3.0 and 4.0
--      whose last name starts with a letter between 'A' and 'M'
--      Sort by GPA descending



-- Q17: Use UNION to create a list of all unique buildings
--      from departments table, show 'department_building' as source



-- Q18: Find instructors hired between 2015 and 2020
--      whose salary is above 80,000
--      and whose first name starts with 'A', 'C', or 'D'
--      Sort by salary descending
