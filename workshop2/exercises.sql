-- ============================================================================
-- EXERCISES: Try these queries yourself
-- ============================================================================
-- Run with: sqlite3 students.db < exercises.sql
-- Or type them manually into the sqlite3 CLI

.mode column
.headers on

-- ============================================================================
-- EXERCISE 1: Show all students with grade exactly 88
-- ============================================================================
.print
.print ========== EXERCISE 1: Find grade = 88 ==========
-- Answer:
SELECT name, grade FROM students WHERE grade = 88;


-- ============================================================================
-- EXERCISE 2: Count how many students scored above 90
-- ============================================================================
.print
.print ========== EXERCISE 2: Count students with grade > 90 ==========
-- Answer:
SELECT COUNT(*) AS num_above_90 FROM students WHERE grade > 90;


-- ============================================================================
-- EXERCISE 3: Find the student with the lowest grade
-- ============================================================================
.print
.print ========== EXERCISE 3: Lowest grade ==========
-- Answer: Use MIN() to find the minimum grade
SELECT name, MIN(grade) AS lowest_grade FROM students;


-- ============================================================================
-- EXERCISE 4: List names and grades, sorted lowest to highest
-- ============================================================================
.print
.print ========== EXERCISE 4: Sort lowest to highest ==========
-- Answer: Use ORDER BY ... ASC (ascending = low to high)
SELECT name, grade FROM students ORDER BY grade ASC;


-- ============================================================================
-- EXERCISE 5: Find all students and their grade status
-- ============================================================================
.print
.print ========== EXERCISE 5: Conditional logic (case statement) ==========
-- Answer: Use CASE to assign labels based on grade
SELECT name, grade,
  CASE
    WHEN grade >= 90 THEN 'Excellent'
    WHEN grade >= 80 THEN 'Good'
    WHEN grade >= 70 THEN 'Pass'
    ELSE 'Fail'
  END AS status
FROM students ORDER BY grade DESC;


-- ============================================================================
-- EXERCISE 6: Find the average grade and count of students per "letter" group
-- ============================================================================
.print
.print ========== EXERCISE 6: Group and aggregate ==========
-- Answer: Use GROUP BY to organize by status
SELECT
  CASE
    WHEN grade >= 90 THEN 'A (90+)'
    WHEN grade >= 80 THEN 'B (80-89)'
    WHEN grade >= 70 THEN 'C (70-79)'
    ELSE 'F (<70)'
  END AS letter_grade,
  COUNT(*) AS num_students,
  AVG(grade) AS avg_grade
FROM students
GROUP BY letter_grade
ORDER BY grade DESC;
