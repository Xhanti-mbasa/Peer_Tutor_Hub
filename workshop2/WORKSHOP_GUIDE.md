# SQL Workshop — Live Demonstration Guide

**Audience:** WeThinkCode students (Yamkela, team)  
**Duration:** 20–30 minutes  
**Goal:** Understand why databases exist and how SQL queries work.

---

## Setup (5 min)

```bash
cd wtc-sql-workshop
python3 init_db.py
```

Output: Shows the 5-row students table is ready.

---

## Part 1: Concept — Volatile vs. Persistent (5 min)

### Problem
You're building a grade-tracking app.

**Naive approach (ArrayList):**
```python
students = [
    {'id': 1, 'name': 'Xhanti', 'grade': 95},
    {'id': 2, 'name': 'Yamkela', 'grade': 88},
    ...
]
print("Grade saved!")
# User closes the app
# Program stops
# Data is GONE
```

Next time the app opens, all grades are gone. Useless.

**Better approach (Database):**
```sql
INSERT INTO students (id, name, grade) VALUES (1, 'Xhanti', 95);
-- Data is written to disk (students.db)
-- Program stops
-- Data survives on disk
-- Next launch, all grades are still there
```

**Key insight:** Memory = fast but temporary. Disk = slow but permanent.

---

## Part 2: The Table Structure (3 min)

Show the table:
```bash
python3 -c "
import sqlite3
conn = sqlite3.connect('students.db')
cursor = conn.cursor()
cursor.execute('SELECT * FROM students')
print('student_id | name    | email                                  | grade')
print('-' * 70)
for row in cursor.fetchall():
    print(f'{row[0]:<10} | {row[1]:<7} | {row[2]:<40} | {row[3]}')
conn.close()
"
```

**What students see:**
- **Rows** (horizontal): Each row = one student's complete record
- **Columns** (vertical): Each column = one type of data (id, name, email, grade)
- **Cells** (intersections): One piece of data

Ask: "How would you find all students who scored above 80 by hand?" (Answer: Read every row, check grade, write down names — ~30 seconds for 5 students, hours for 500)

---

## Part 3: Live Queries (12 min)

### Query 1: Show everything
```sql
SELECT * FROM students;
```

**Why:** See the full table structure.

---

### Query 2: Select specific columns
```sql
SELECT name, grade FROM students;
```

**Why:** "I only care about these two columns, not email."

Show: Smaller output, easier to focus.

---

### Query 3: Filter with WHERE (THE KEY MOMENT)
```sql
SELECT name, grade FROM students WHERE grade > 80;
```

**Demo output:**
```
Xhanti: 95
Yamkela: 88
Anita: 92
Thabo: 82
```

**Ask:** "How many students passed (>80)?"  
**Show:** "One SQL query. One second. Instead of checking 5 rows by hand."

**Emphasize:** This is why databases exist. Scale to 1 million students and SQL is still one line.

---

### Query 4: Sort results
```sql
SELECT name, grade FROM students ORDER BY grade DESC;
```

**Show:** Students in order from highest to lowest grade.

**Why:** "Who's the top performer?"

---

### Query 5: Count results
```sql
SELECT COUNT(*) FROM students WHERE grade > 85;
```

**Output:** `3 students`

**Why:** "What's our distribution?" (quick summary instead of counting by hand)

---

### Query 6: Calculate average
```sql
SELECT AVG(grade) FROM students;
```

**Output:** `87.0`

**Why:** "How's the class doing on average?"

---

## Part 4: Exercises (5 min)

Ask students to write these queries (answers in `exercises.sql`):

1. **Find all students with grade exactly 88**
   ```sql
   SELECT name FROM students WHERE grade = 88;
   ```

2. **Count students with grade > 90**
   ```sql
   SELECT COUNT(*) FROM students WHERE grade > 90;
   ```

3. **Find the student with the lowest grade**
   ```sql
   SELECT name, MIN(grade) FROM students;
   ```

4. **Sort by grade, lowest to highest**
   ```sql
   SELECT name, grade FROM students ORDER BY grade ASC;
   ```

---

## Key Takeaways

| Concept | Why it matters |
|---------|----------------|
| **Volatility** | Memory disappears; databases persist |
| **SQL** | A standard tool for asking questions of data |
| **WHERE** | Filter rows to answer specific questions |
| **Aggregation** | COUNT, AVG, MIN, MAX answer summary questions |
| **Scale** | One query works for 5 rows or 1 million rows |

---

## After the Workshop

- Students run `python3 init_db.py` on their own machines
- They edit the `schema.sql` to add their own data (e.g., friends' names/ages)
- They write new queries in `exercises.sql`
- Reference `CHEATSHEET.md` when stuck

---

## Repo structure (show on screen)
```
wtc-sql-workshop/
├── README.md                 (How to use this repo)
├── CHEATSHEET.md            (Quick SQL reference)
├── WORKSHOP_GUIDE.md        (This file)
├── schema.sql               (Table structure + sample data)
├── queries.sql              (6 worked examples)
├── exercises.sql            (Practice problems + solutions)
├── init_db.py               (Generate students.db)
└── students.db              (Actual SQLite database)
```

---

## Troubleshooting

**"Python not found"**
- Install Python 3: `apt-get install python3`

**"Can't connect to database"**
- Delete `students.db` and run `python3 init_db.py` again

**"Want to run with SQLite CLI?"**
- Install SQLite: `apt-get install sqlite3`
- Run: `sqlite3 students.db`
- Load queries: `sqlite> .read queries.sql`

---

## Extras (if time permits)

### Conditional logic
```sql
SELECT name, grade,
  CASE
    WHEN grade >= 90 THEN 'Excellent'
    WHEN grade >= 80 THEN 'Good'
    ELSE 'Pass'
  END AS status
FROM students;
```

### Group and aggregate
```sql
SELECT
  CASE WHEN grade >= 90 THEN 'A' ELSE 'B' END AS letter,
  COUNT(*) AS num_students,
  AVG(grade) AS avg
FROM students
GROUP BY letter;
```

---

## Notes for the tutor (Xhanti)

- **Keep it concrete:** Always tie queries back to real questions ("Who passed?")
- **Show the output:** Run live; let students see results instantly
- **Scale the concept:** Point out that this works for 5 students AND 1 million
- **Emphasize persistence:** The biggest "aha" moment is when they understand data survives
- **Exercises first, then solutions:** Let them struggle, then show answers
- **Repo is reusable:** Every time you tutor this, clone and run — no setup needed
