> sudo -u postgres psql
[sudo] password for shatter: 
Sorry, try again.
[sudo] password for shatter: 
psql (18.4)
Type "help" for help.

postgres=# 
postgres=# 
postgres=# 
postgres=# /l
postgres-# CREATE DATABASE students;
ERROR:  syntax error at or near "/"
LINE 1: /l
        ^
postgres=# CREATE DATABASE students;
CREATE DATABASE
postgres=# \l
                                                     List of databases
   Name    |  Owner   | Encoding | Locale Provider |   Collate   |    Ctype    | Locale | ICU Rules |   Access privileges   
-----------+----------+----------+-----------------+-------------+-------------+--------+-----------+-----------------------
 bank_db   | postgres | UTF8     | libc            | en_ZA.UTF-8 | en_ZA.UTF-8 |        |           | =Tc/postgres         +
           |          |          |                 |             |             |        |           | postgres=CTc/postgres+
           |          |          |                 |             |             |        |           | app_user=CTc/postgres
 postgres  | postgres | UTF8     | libc            | en_ZA.UTF-8 | en_ZA.UTF-8 |        |           | 
 students  | postgres | UTF8     | libc            | en_ZA.UTF-8 | en_ZA.UTF-8 |        |           | 
 template0 | postgres | UTF8     | libc            | en_ZA.UTF-8 | en_ZA.UTF-8 |        |           | =c/postgres          +
           |          |          |                 |             |             |        |           | postgres=CTc/postgres
 template1 | postgres | UTF8     | libc            | en_ZA.UTF-8 | en_ZA.UTF-8 |        |           | =c/postgres          +
           |          |          |                 |             |             |        |           | postgres=CTc/postgres
(5 rows)

postgres=# \c students 
You are now connected to database "students" as user "postgres".
students=# SELECT * stud

students=# create table students;
ERROR:  syntax error at or near ";"
LINE 1: create table students;
                             ^
students=# create table student_table;
ERROR:  syntax error at or near ";"
LINE 1: create table student_table;
                                  ^
students=# 
students=# CREATE TABLE students (
    student_id INTEGER PRIMARY KEY,
    student_name TEXT NOT NULL,
    email TEXT NOT NULL,
    grade INTEGER NOT NULL
);
CREATE TABLE
students=# SELECT * FROM students;
 student_id | student_name | email | grade 
------------+--------------+-------+-------
(0 rows)

students=# 
-- Insert sample data (5 students)
INSERT INTO students (student_id, student_name, email, grade) VALUES
(1, 'Xhanti', 'xhmohcpt025@student.wethinkcode.co.za', 95),
(2, 'Yamkela', 'yamkela@student.wethinkcode.co.za', 88),
(3, 'Sipho', 'sipho@student.wethinkcode.co.za', 78),
(4, 'Anita', 'anita@student.wethinkcode.co.za', 92),
(5, 'Thabo', 'thabo@student.wethinkcode.co.za', 82);
INSERT 0 5
students=# SELECT * FROM students;
 student_id | student_name |                 email                 | grade 
------------+--------------+---------------------------------------+-------
          1 | Xhanti       | xhmohcpt025@student.wethinkcode.co.za |    95
          2 | Yamkela      | yamkela@student.wethinkcode.co.za     |    88
          3 | Sipho        | sipho@student.wethinkcode.co.za       |    78
          4 | Anita        | anita@student.wethinkcode.co.za       |    92
          5 | Thabo        | thabo@student.wethinkcode.co.za       |    82
(5 rows)

students=#                        
-Insert sample data (5 students)
INSERT INTO students (student_id, student_name, email, grade) VALUES
(1, 'Xhanti', 'xhmohcpt025@student.wethinkcode.co.za', 95),
(2, 'Yamkela', 'yamkela@student.wethinkcode.co.za', 88),
(3, 'Sipho', 'sipho@student.wethinkcode.co.za', 78),
(4, 'Anita', 'anita@student.wethinkcode.co.za', 92),
(5, 'Thabo', 'thabo@student.wethinkcode.co.za', 82);
ERROR:  syntax error at or near "-"
LINE 1: -Insert sample data (5 students)
        ^
students=# 