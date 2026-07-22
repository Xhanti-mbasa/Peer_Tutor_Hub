# Usage Examples — Run These in Your Workshop

## Quick Start

```bash
cd /home/xhanti/workshop2
python3 init_db.py
```

---

## Example 1: Show the Full Table

```bash
python3 << 'PYTHON'
import sqlite3
conn = sqlite3.connect('students.db')
cursor = conn.cursor()
cursor.execute('SELECT * FROM students;')
print("Full table:")
print("ID | Name    | Email                             | Grade")
print("-" * 65)
for row in cursor.fetchall():
    print(f"{row[0]:<2} | {row[1]:<7} | {row[2]:<33} | {row[3]}")
conn.close()
PYTHON
```

**Output:**
```
Full table:
ID | Name    | Email                             | Grade
-
 1 | Xhanti  | xhmohcpt025@student.wethinkcode.co.za | 95
 2 | Yamkela | yamkela@student.wethinkcode.co.za    | 88
 3 | Sipho   | sipho@student.wethinkcode.co.za      | 78
 4 | Anita   | anita@student.wethinkcode.co.za      | 92
 5 | Thabo   | thabo@student.wethinkcode.co.za      | 82
```

---

## Example 2: Filter — Find Students with Grade > 80

**The key demonstration:**

```bash
python3 << 'PYTHON'
import sqlite3
conn = sqlite3.connect('students.db')
cursor = conn.cursor()

print("Students with grade > 80:")
cursor.execute('SELECT name, grade FROM students WHERE grade > 80;')
for row in cursor.fetchall():
    print(f"  {row[0]}: {row[1]}")

conn.close()
PYTHON
```

**Output:**
```
Students with grade > 80:
  Xhanti: 95
  Yamkela: 88
  Anita: 92
  Thabo: 82
```

**Point to students:** "One SQL line. Instant. Scales to 1 million rows."

---

## Example 3: Sort by Grade (Highest First)

```bash
python3 << 'PYTHON'
import sqlite3
conn = sqlite3.connect('students.db')
cursor = conn.cursor()

print("Students ranked by grade:")
cursor.execute('SELECT name, grade FROM students ORDER BY grade DESC;')
for i, row in enumerate(cursor.fetchall(), 1):
    print(f"  {i}. {row[0]:<10} {row[1]}")

conn.close()
PYTHON
```

**Output:**
```
Students ranked by grade:
  1. Xhanti     95
  2. Anita      92
  3. Yamkela    88
  4. Thabo      82
  5. Sipho      78
```

---

## Example 4: Count & Average

```bash
python3 << 'PYTHON'
import sqlite3
conn = sqlite3.connect('students.db')
cursor = conn.cursor()

cursor.execute('SELECT COUNT(*) FROM students;')
total = cursor.fetchone()[0]

cursor.execute('SELECT COUNT(*) FROM students WHERE grade > 85;')
high = cursor.fetchone()[0]

cursor.execute('SELECT AVG(grade) FROM students;')
avg = cursor.fetchone()[0]

print(f"Total students: {total}")
print(f"Students above 85: {high}")
print(f"Class average: {avg:.1f}")

conn.close()
PYTHON
```

**Output:**
```
Total students: 5
Students above 85: 3
Class average: 87.0
```

---

## Example 5: Conditional Logic (CASE)

```bash
python3 << 'PYTHON'
import sqlite3
conn = sqlite3.connect('students.db')
cursor = conn.cursor()

print("Student grades with letter status:")
cursor.execute('''
SELECT name, grade,
  CASE
    WHEN grade >= 90 THEN 'A'
    WHEN grade >= 80 THEN 'B'
    WHEN grade >= 70 THEN 'C'
    ELSE 'F'
  END AS letter
FROM students
ORDER BY grade DESC;
''')

for row in cursor.fetchall():
    print(f"  {row[0]:<10} {row[1]:<3} → {row[2]}")

conn.close()
PYTHON
```

**Output:**
```
Student grades with letter status:
  Xhanti     95  → A
  Anita      92  → A
  Yamkela    88  → B
  Thabo      82  → B
  Sipho      78  → C
```

---

## Example 6: Compare Memory vs Database

### Memory (ArrayList) — Data disappears

```python
# Python
students = [
    {'id': 1, 'name': 'Xhanti', 'grade': 95},
    {'id': 2, 'name': 'Yamkela', 'grade': 88},
]
print(students)
# Program stops
# MEMORY CLEARED — DATA IS GONE ✗
```

### Database (SQL) — Data persists

```bash
python3 << 'PYTHON'
import sqlite3
conn = sqlite3.connect('students.db')  # Data written to disk
cursor = conn.cursor()
cursor.execute('SELECT * FROM students;')
print(cursor.fetchall())
conn.close()
# Program stops
# DATABASE SURVIVES — DATA PERSISTS ✓
# Next time you run this, data is still there
PYTHON
```

---

## Exercise Answers (for tutor)

### Exercise 1: Show students with grade = 88

```sql
SELECT name FROM students WHERE grade = 88;
```

**Answer:** Yamkela

---

### Exercise 2: Count students with grade > 90

```sql
SELECT COUNT(*) FROM students WHERE grade > 90;
```

**Answer:** 2 (Xhanti and Anita)

---

### Exercise 3: Student with lowest grade

```sql
SELECT name, MIN(grade) FROM students;
```

**Answer:** Sipho: 78

---

### Exercise 4: Sort lowest to highest

```sql
SELECT name, grade FROM students ORDER BY grade ASC;
```

**Answer:**
```
Sipho: 78
Thabo: 82
Yamkela: 88
Anita: 92
Xhanti: 95
```

---

### Exercise 5: Grade status with CASE

```sql
SELECT name, grade,
  CASE
    WHEN grade >= 90 THEN 'Excellent'
    WHEN grade >= 80 THEN 'Good'
    WHEN grade >= 70 THEN 'Pass'
    ELSE 'Fail'
  END AS status
FROM students
ORDER BY grade DESC;
```

---

### Exercise 6: Group by letter grade

```sql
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
```

**Answer:**
```
A (90+): 2 students, avg 93.5
B (80-89): 2 students, avg 85.0
C (70-79): 1 student, avg 78.0
```

---

## Copy-Paste Cheat — Show All 6 Queries

Run this single Python script to show all queries:

```bash
python3 << 'PYTHON'
import sqlite3
conn = sqlite3.connect('students.db')
cursor = conn.cursor()

queries = [
    ("Show all", "SELECT * FROM students;"),
    ("Names & grades", "SELECT name, grade FROM students;"),
    ("Grade > 80", "SELECT name, grade FROM students WHERE grade > 80;"),
    ("Sorted high→low", "SELECT name, grade FROM students ORDER BY grade DESC;"),
    ("Count > 85", "SELECT COUNT(*) FROM students WHERE grade > 85;"),
    ("Class average", "SELECT AVG(grade) FROM students;"),
]

for title, sql in queries:
    print(f"\n{title}: {sql}")
    print("-" * 60)
    cursor.execute(sql)
    for row in cursor.fetchall():
        print(f"  {row}")

conn.close()
PYTHON
```

---

## Teaching Tips

1. **Start with Example 2** — the WHERE clause is the "aha" moment
2. **Show the output live** — students need to see SQL working
3. **Scale the story** — "This works for 5 students AND 1 million"
4. **Give them exercises** — they learn by doing, not watching
5. **Reference CHEATSHEET.md** — when students ask "what's the syntax for...?"

---

## Next Steps for Students

After the workshop, students can:

1. Clone this repo and run `python3 init_db.py`
2. Edit `schema.sql` to add their own data
3. Write new queries to answer their own questions
4. Build a small project (e.g., a quiz tracker with grades)

