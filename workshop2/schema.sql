-- ============================================================================
-- SCHEMA: students table
-- ============================================================================
-- This file defines the table structure and loads sample data.
-- Run with: sqlite3 students.db < schema.sql

-- Drop existing table (safe for re-runs)
DROP TABLE IF EXISTS students;

-- Create the table
-- PRIMARY KEY = unique identifier for each row
-- TEXT = stores strings (names, emails)
-- INTEGER = stores whole numbers (grades)
-- NOT NULL = every row MUST have this value
CREATE TABLE students (
    student_id INTEGER PRIMARY KEY,
    student_name TEXT NOT NULL,
    email TEXT NOT NULL,
    grade INTEGER NOT NULL
);

-- Insert sample data (5 students)
INSERT INTO students (student_id, student_name, email, grade) VALUES
(1, 'Xhanti', 'xhmohcpt025@student.wethinkcode.co.za', 95),
(2, 'Yamkela', 'yamkela@student.wethinkcode.co.za', 88),
(3, 'Sipho', 'sipho@student.wethinkcode.co.za', 78),
(4, 'Anita', 'anita@student.wethinkcode.co.za', 92),
(5, 'Thabo', 'thabo@student.wethinkcode.co.za', 82);

-- Verify (show all rows)
.mode column
.headers on
SELECT * FROM students;
