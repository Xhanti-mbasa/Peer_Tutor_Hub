# SQL Cheat Sheet — Quick Reference

## Basic Syntax

```sql
SELECT column1, column2 FROM table_name WHERE condition ORDER BY column ASC/DESC;
```

## Examples from the Workshop

### 1. Show all data
```sql
SELECT * FROM students;
```

### 2. Show specific columns
```sql
SELECT name, grade FROM students;
```

### 3. Filter (WHERE)
```sql
SELECT name, grade FROM students WHERE grade > 80;
SELECT name, grade FROM students WHERE grade = 88;
SELECT name FROM students WHERE name = 'Xhanti';
```

### 4. Sort (ORDER BY)
```sql
SELECT name, grade FROM students ORDER BY grade DESC;  -- Highest first
SELECT name, grade FROM students ORDER BY grade ASC;   -- Lowest first
```

### 5. Count (aggregation)
```sql
SELECT COUNT(*) FROM students;
SELECT COUNT(*) FROM students WHERE grade > 85;
```

### 6. Average (aggregation)
```sql
SELECT AVG(grade) FROM students;
SELECT AVG(grade) FROM students WHERE grade > 80;
```

### 7. Min/Max
```sql
SELECT MIN(grade) FROM students;
SELECT MAX(grade) FROM students;
SELECT name, MIN(grade) FROM students;
```

### 8. Conditional logic (CASE)
```sql
SELECT name, grade,
  CASE
    WHEN grade >= 90 THEN 'Excellent'
    WHEN grade >= 80 THEN 'Good'
    ELSE 'Pass'
  END AS status
FROM students;
```

### 9. Group and aggregate (GROUP BY)
```sql
SELECT
  CASE WHEN grade >= 90 THEN 'A' ELSE 'B' END AS letter,
  COUNT(*) AS num_students,
  AVG(grade) AS avg_grade
FROM students
GROUP BY letter;
```

## Common WHERE operators

| Operator | Example | Meaning |
|----------|---------|---------|
| `=` | `grade = 88` | Equal to |
| `>` | `grade > 80` | Greater than |
| `<` | `grade < 80` | Less than |
| `>=` | `grade >= 90` | Greater than or equal |
| `<=` | `grade <= 80` | Less than or equal |
| `!=` | `grade != 95` | Not equal |
| `BETWEEN` | `grade BETWEEN 80 AND 90` | Range |
| `IN` | `grade IN (88, 92, 95)` | One of multiple values |
| `LIKE` | `name LIKE 'X%'` | Pattern match |

## Common aggregate functions

| Function | What it does |
|----------|-------------|
| `COUNT(*)` | Count rows |
| `SUM(column)` | Add up values |
| `AVG(column)` | Average values |
| `MIN(column)` | Smallest value |
| `MAX(column)` | Largest value |

## Running queries

### Using Python
```python
import sqlite3
conn = sqlite3.connect('students.db')
cursor = conn.cursor()
cursor.execute('SELECT * FROM students WHERE grade > 80')
results = cursor.fetchall()
for row in results:
    print(row)
```

### Using terminal (if SQLite3 CLI is available)
```bash
sqlite3 students.db
sqlite> SELECT * FROM students;
sqlite> .quit
```

### Using the provided scripts
```bash
# View the demo queries
python3 init_db.py

# Run practice exercises
python3 -c "import sqlite3; conn = sqlite3.connect('students.db'); cursor = conn.cursor(); cursor.execute('SELECT name, grade FROM students WHERE grade > 80'); print([row for row in cursor.fetchall()])"
```

## Key concept: Volatile vs. Persistent

**ArrayList (Memory):**
```python
students = [{'id': 1, 'name': 'Xhanti', 'grade': 95}, ...]
# Program stops → DATA IS GONE
```

**SQLite (Database):**
```sql
SELECT * FROM students;
-- Program stops → DATA SURVIVES
-- Next time you run the program, all data is still there
```
