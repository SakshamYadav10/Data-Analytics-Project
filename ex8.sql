
.mode csv -- to interpret as csv format
.headers on -- first row contains column names

DROP TABLE IF EXISTS raw_students;
DROP TABLE IF EXISTS raw_faculty;

CREATE TABLE raw_students (  --create table for raw students data 
    student_name TEXT,
    student_id TEXT,
    student_email TEXT,
    programme TEXT,
    year INTEGER,
    address TEXT,
    contact TEXT,
    module_id TEXT,
    module_name TEXT,
    module_leader TEXT,
    lecturer1 TEXT,
    lecturer2 TEXT,
    name TEXT,
    building TEXT,
    room TEXT,
    exam_mark REAL,
    coursework1 REAL,
    coursework2 REAL,
    coursework3 REAL
);

CREATE TABLE raw_faculty (  --create table for raw faculty data
    name TEXT,
    building TEXT,
    room TEXT,
    capacity INTEGER
);

.import --skip 1 students.csv raw_students
.import --skip 1 faculty.csv raw_faculty
