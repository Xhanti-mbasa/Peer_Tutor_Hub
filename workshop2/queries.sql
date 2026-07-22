-- ============================================================================
-- QUERIES: Six worked examples for the workshop
-- ============================================================================
-- Run with: sqlite3 students.db < queries.sql
-- Or load these inside sqlite3 CLI: sqlite> .read queries.sql

.mode column
.headers on
.width 12 15 40 8

-- ============================================================================
-- QUERY 1: Show ALL data (all rows, all columns)
-- ============================================================================
-- This is what the TABLE LOOKS LIKE.
-- Answer: "Give me the full student record"
.print
.print ========== QUERY 1: SELECT * (Show everything) ==========
SELECT * FROM students;


-- ============================================================================
-- QUERY 2: Show only specific columns
-- ============================================================================
-- Sometimes you only care about name and grade, not email.
-- Answer: "I only need name and grade"
.print
.print ========== QUERY 2: SELECT name, grade (specific columns) ==========
SELECT name, grade FROM students;


-- ============================================================================
-- QUERY 3: FILTER with WHERE — Find all students who scored above 80
-- ============================================================================
-- This is the power of SQL. Instead of reading 500 rows by hand,
-- SQL does it in one line.
-- Answer: "Who passed?" (assuming 80 is the passing grade)
.print
.print ========== QUERY 3: WHERE grade > 80 (filtering) ==========
SELECT name, grade FROM students WHERE grade > 80;


-- ============================================================================
-- QUERY 4: SORT results — Order by grade (highest to lowest)
-- ============================================================================
-- Answer: "Who's the top performer?"
.print
.print ========== QUERY 4: ORDER BY (sorting) ==========
SELECT name, grade FROM students ORDER BY grade DESC;


-- ============================================================================
-- QUERY 5: COUNT — How many students scored above 85?
-- ============================================================================
-- Answer: "What's our distribution?"
.print
.print ========== QUERY 5: COUNT (aggregation) ==========
SELECT COUNT(*) AS num_high_performers FROM students WHERE grade > 85;


-- ============================================================================
-- QUERY 6: AVERAGE — What's the class average?
-- ============================================================================
-- Answer: "How's the cohort performing?"
.print
.print ========== QUERY 6: AVG (aggregation) ==========
SELECT AVG(grade) AS class_average FROM students;


-- ============================================================================
-- BONUS: Compare Python ArrayList vs SQL Database
-- ============================================================================
.print
.print ========== CONCEPTUAL COMPARISON ==========
.print
.print PYTHON (ArrayList):
.print   students = [
.print     {"id": 1, "name": "Xhanti", "grade": 95},
.print     {"id": 2, "name": "Yamkela", "grade": 88},
.print     ...
.print   ]
.print   # Close program → data is gone
.print
.print SQL (Database):
.print   SELECT name, grade FROM students WHERE grade > 80;
.print   -- Close program → data persists to disk
.print   -- Run query anytime, same result
.print
