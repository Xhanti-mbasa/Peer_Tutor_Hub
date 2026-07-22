# SQL Fundamentals Workshop

A hands-on SQLite database for understanding how databases persist data and solve real queries.

## Quick Start

```bash
# Install SQLite (if needed)
# Ubuntu/Debian: sudo apt-get install sqlite3
# macOS: brew install sqlite3

# Open the database
sqlite3 students.db

# Run the provided queries
sqlite> .read queries.sql

# Or import the schema manually
sqlite> .read schema.sql
```

## What's in here?

### `schema.sql`
Defines the `students` table with:
- `student_id` (primary key)
- `name`
- `email`
- `grade`

Includes sample data for 5 students.

### `queries.sql`
Six worked examples showing:
1. View all data
2. Select specific columns
3. Filter with WHERE (grade > 80)
4. Sort results (ORDER BY)
5. Count results
6. Calculate average

### `students.db`
The actual SQLite database file (generated after running schema.sql).

## Workshop Flow

**Concept**: Memory (RAM) vanishes when the program stops. Databases persist to disk.

**Demo**:
1. Show the table structure (run Query 1)
2. Ask: "How would you find all students who scored above 80?"
3. Run Query 3 → show the result in **one line of SQL**
4. Compare to manual: "By hand, this takes 5 minutes. SQL does it instantly."

## Why this matters

- **ArrayList**: Data lives in RAM. Program stops → data is gone.
- **Database**: Data lives on disk. Program stops → data survives.
- **SQL**: The tool that lets you ask questions of that persistent data.

## For your own data

Edit `schema.sql`:
- Change table name, column names, data types
- Add more students
- Run `sqlite3 < schema.sql` to regenerate `students.db`
- Update `queries.sql` with new example queries

## Exercises for students

1. Open `sqlite3 students.db`
2. Run `.read schema.sql` to load the data
3. Try these:
   - Show all students with grade exactly 88
   - Count how many students scored above 90
   - Find the student with the lowest grade
   - List names and grades, sorted lowest to highest

(Answers in `exercises.sql`)
