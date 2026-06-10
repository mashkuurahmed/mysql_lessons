=============================================================================
 DAY 15: INDEXES & PERFORMANCE
=============================================================================
 Indexes make queries faster by allowing MySQL to find rows without
 scanning the entire table (like a book's index).

USE university;

=============================================================================
 HOW INDEXES WORK
=============================================================================
 Without index: MySQL scans every row (full table scan) - SLOW on big tables
 With index:    MySQL uses a B-Tree structure to find rows instantly

 Tradeoff: Indexes speed up SELECT but slow down INSERT/UPDATE/DELETE
           (because the index must be updated too).
           They also use disk space.

=============================================================================
 SHOW EXISTING INDEXES
=============================================================================

-- See all indexes on a table
SHOW INDEX FROM students;

-- What you'll see:
-- Primary key is always an index (clustered index in InnoDB)
-- UNIQUE constraints create indexes automatically
-- Foreign keys are NOT automatically indexed (but should be!)

=============================================================================
 CREATE INDEX
=============================================================================

-- Basic index on one column
CREATE INDEX idx_students_last_name ON students(last_name);

-- Index on multiple columns (composite index)
CREATE INDEX idx_students_major_gpa ON students(major, gpa);

-- The order matters! (major, gpa) is different from (gpa, major)

-- Unique index (like a UNIQUE constraint)
CREATE UNIQUE INDEX idx_students_email_unique ON students(email);

-- Full-text index (for text searching)
-- CREATE FULLTEXT INDEX idx_course_name ON courses(course_name);

=============================================================================
 EXPLAIN - ANALYZE QUERY PERFORMANCE
=============================================================================
 EXPLAIN shows how MySQL executes a query - which indexes it uses,
 how many rows it examines, etc.

-- Before creating indexes, see how queries are executed
EXPLAIN SELECT * FROM students WHERE last_name = 'Smith';

-- The output columns:
--   type: ALL = full table scan (bad), ref/range = using index (good)
--   rows: estimated number of rows examined (lower is better)
--   key: which index is used (NULL = no index used)
--   Extra: 'Using where', 'Using index', etc.

EXPLAIN SELECT * FROM students
WHERE major = 'Computer Science' AND gpa > 3.5;

-- After creating the composite index on (major, gpa), type improves
-- from ALL (or range) to ref.

=============================================================================
 WHEN INDEXES HELP
=============================================================================

-- Queries that benefit from indexes:
-- 1. WHERE clauses
-- 2. JOIN conditions (especially foreign keys)
-- 3. ORDER BY (avoids filesort)
-- 4. GROUP BY (avoids temporary tables)
-- 5. MIN/MAX (finds extremes faster)

-- These queries will use the index:
SELECT * FROM students WHERE last_name = 'Johnson';
SELECT * FROM students WHERE major = 'CS' ORDER BY gpa DESC;
SELECT * FROM students ORDER BY last_name;

-- These may NOT use the index:
SELECT * FROM students WHERE LOWER(last_name) = 'johnson';  -- function on column
SELECT * FROM students WHERE last_name LIKE '%son';         -- leading wildcard

=============================================================================
 COMPOSITE INDEX RULES (LEFTMOST PREFIX)
=============================================================================
 For composite index on (col1, col2, col3), the index helps for:
   - col1 only (yes)
   - col1 AND col2 (yes)
   - col1 AND col2 AND col3 (yes)
   - col2 only (NO - skips the leftmost)
   - col3 only (NO)
   - col2 AND col3 (NO - skips col1)

-- Our index: (major, gpa)
-- Good: WHERE major = 'CS'
-- Good: WHERE major = 'CS' AND gpa > 3.5
-- Good: WHERE major = 'CS' ORDER BY gpa
-- BAD:  WHERE gpa > 3.5 (no major condition)

=============================================================================
 INDEXING FOREIGN KEYS
=============================================================================
 Foreign keys are NOT automatically indexed in MySQL.
 Always index foreign key columns for JOIN performance.

-- Check if our foreign keys are indexed
SHOW INDEX FROM enrollments;
-- student_id and course_id may not have indexes

-- Add indexes for foreign keys
CREATE INDEX idx_enrollments_student ON enrollments(student_id);
CREATE INDEX idx_enrollments_course ON enrollments(course_id);

CREATE INDEX idx_courses_instructor ON courses(instructor_id);
CREATE INDEX idx_courses_dept ON courses(dept_id);

CREATE INDEX idx_students_dept ON students(dept_id);
CREATE INDEX idx_instructors_dept ON instructors(dept_id);

=============================================================================
 COMPARING QUERY PERFORMANCE
=============================================================================

-- Before and after: compare with EXPLAIN

-- Without index (if we dropped it):
-- EXPLAIN SELECT * FROM students WHERE gpa > 3.5;

-- The gpa column isn't indexed (our composite index starts with major)
-- So this query might do a full table scan.

-- Create index on gpa
CREATE INDEX idx_gpa ON students(gpa);

-- Now check again
EXPLAIN SELECT * FROM students WHERE gpa > 3.5;
-- Should show type = range (using index)

=============================================================================
 AVOIDING COMMON INDEXING MISTAKES
=============================================================================

-- 1. Over-indexing (too many indexes slows writes)
-- 2. Indexing columns with low cardinality (e.g., boolean)
-- 3. Not indexing foreign keys
-- 4. Using functions on indexed columns
-- 5. Leading wildcard LIKE '%text'
-- 6. OR conditions can prevent index use

-- Good: column = 'value', column > 5, column LIKE 'prefix%'
-- Bad:  FUNCTION(column) = 'value', column LIKE '%anything'

=============================================================================
 QUERY OPTIMIZATION TIPS
=============================================================================

-- 1. SELECT only needed columns (avoid SELECT *)
EXPLAIN SELECT * FROM students WHERE major = 'Computer Science';
EXPLAIN SELECT first_name, last_name FROM students WHERE major = 'Computer Science';
-- Second query may use "covering index" if all columns are in the index

-- 2. Use EXISTS instead of IN for subqueries (often faster)
-- IN:
SELECT * FROM students
WHERE student_id IN (SELECT student_id FROM enrollments);
-- EXISTS:
SELECT * FROM students s
WHERE EXISTS (SELECT 1 FROM enrollments e WHERE e.student_id = s.student_id);

-- 3. Avoid unnecessary ORDER BY, DISTINCT, GROUP BY
-- 4. Use LIMIT when you don't need all rows
-- 5. Write sargable queries (Search ARGument ABLE)
--    Bad:  WHERE YEAR(hire_date) = 2020
--    Good: WHERE hire_date >= '2020-01-01' AND hire_date < '2021-01-01'

-- Compare:
EXPLAIN SELECT * FROM instructors WHERE YEAR(hire_date) = 2020;
EXPLAIN SELECT * FROM instructors WHERE hire_date >= '2020-01-01' AND hire_date < '2021-01-01';
-- Second query can use an index on hire_date; first cannot

=============================================================================
 PRACTICE QUERIES
=============================================================================

-- 1. SHOW INDEX from all tables
-- 2. Use EXPLAIN to analyze a query before and after creating an index
-- 3. Create appropriate indexes for foreign keys
-- 4. Compare IN vs EXISTS with EXPLAIN
-- 5. Write a sargable version of a query with YEAR() function
-- 6. Create a composite index that would help a specific query
