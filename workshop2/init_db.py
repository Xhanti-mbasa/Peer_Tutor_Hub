#!/usr/bin/env python3
"""
Initialize the SQLite database with sample data.
Run: python3 init_db.py
"""

import sqlite3
import os

# Create/connect to the database
db_path = 'students.db'
conn = sqlite3.connect(db_path)
cursor = conn.cursor()

# Drop existing table (safe for re-runs)
cursor.execute('DROP TABLE IF EXISTS students;')

# Create the table
cursor.execute('''
CREATE TABLE students (
    student_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    email TEXT NOT NULL,
    grade INTEGER NOT NULL
);
''')

# Insert sample data
sample_data = [
    (1, 'Xhanti', 'xhmohcpt025@student.wethinkcode.co.za', 95),
    (2, 'Yamkela', 'yamkela@student.wethinkcode.co.za', 88),
    (3, 'Sipho', 'sipho@student.wethinkcode.co.za', 78),
    (4, 'Anita', 'anita@student.wethinkcode.co.za', 92),
    (5, 'Thabo', 'thabo@student.wethinkcode.co.za', 82),
]

cursor.executemany(
    'INSERT INTO students (student_id, name, email, grade) VALUES (?, ?, ?, ?)',
    sample_data
)

# Commit changes
conn.commit()

# Verify
cursor.execute('SELECT * FROM students;')
rows = cursor.fetchall()

print(f"✓ Database created: {db_path}")
print(f"✓ Table created: students")
print(f"✓ Sample data inserted: {len(rows)} rows\n")

print("student_id | name    | email                                    | grade")
print("-" * 70)
for row in rows:
    print(f"{row[0]:<10} | {row[1]:<7} | {row[2]:<40} | {row[3]}")

conn.close()
print("\n✓ Ready to query! Try: python3 -c \"import sqlite3; conn = sqlite3.connect('students.db'); cursor = conn.cursor(); cursor.execute('SELECT * FROM students WHERE grade > 80'); print([row for row in cursor.fetchall()])\"")
