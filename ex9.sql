

DROP TABLE IF EXISTS STUDENT;
DROP TABLE IF EXISTS MODULE;
DROP TABLE IF EXISTS ENROLMENT;
DROP TABLE IF EXISTS MODULE_LECTURER;
DROP TABLE IF EXISTS ASSESSMENT_RESULT;
DROP TABLE IF EXISTS BUILDING;
DROP TABLE IF EXISTS ROOM;

CREATE TABLE STUDENT (
    student_id TEXT PRIMARY KEY,
    student_name TEXT,
    student_email TEXT,
    programme TEXT,
    year INTEGER,
    address TEXT,
    contact TEXT
);

INSERT INTO STUDENT (student_id, student_name, student_email, programme, year, address, contact)
SELECT DISTINCT
    student_id,
    student_name,
    student_email,
    programme,
    year,
    address,
    contact
FROM raw_students;

CREATE TABLE MODULE (
    module_id TEXT PRIMARY KEY,
    module_name TEXT,
    module_leader TEXT,
    name TEXT,
    building TEXT,
    room TEXT
);

INSERT INTO MODULE (module_id, module_name, module_leader, name, building, room)
SELECT DISTINCT
    module_id,
    module_name,
    module_leader,
    name,
    building,
    room
FROM raw_students;

CREATE TABLE ENROLMENT (
    student_id TEXT,
    module_id TEXT,
    PRIMARY KEY (student_id, module_id)
);

INSERT INTO ENROLMENT (student_id, module_id)
SELECT DISTINCT
    student_id,
    module_id
FROM raw_students;

CREATE TABLE MODULE_LECTURER (
    module_id TEXT,
    lecturer_name TEXT,
    PRIMARY KEY (module_id, lecturer_name)
);

INSERT INTO MODULE_LECTURER (module_id, lecturer_name)
SELECT module_id, lecturer_name
FROM (
    SELECT DISTINCT module_id, lecturer1 AS lecturer_name
    FROM raw_students
    WHERE lecturer1 IS NOT NULL AND lecturer1 <> ''

    UNION

    SELECT DISTINCT module_id, lecturer2 AS lecturer_name
    FROM raw_students
    WHERE lecturer2 IS NOT NULL AND lecturer2 <> ''
);

CREATE TABLE ASSESSMENT_RESULT (
    student_id TEXT,
    module_id TEXT,
    assessment_name TEXT,
    mark REAL,
    PRIMARY KEY (student_id, module_id, assessment_name)
);

INSERT INTO ASSESSMENT_RESULT (student_id, module_id, assessment_name, mark)
SELECT student_id, module_id, assessment_name, mark
FROM (
    SELECT DISTINCT
        student_id,
        module_id,
        'exam' AS assessment_name,
        exam_mark AS mark
    FROM raw_students
    WHERE exam_mark IS NOT NULL AND exam_mark <> ''

    UNION

    SELECT DISTINCT
        student_id,
        module_id,
        'coursework1' AS assessment_name,
        coursework1 AS mark
    FROM raw_students
    WHERE coursework1 IS NOT NULL AND coursework1 <> ''

    UNION

    SELECT DISTINCT
        student_id,
        module_id,
        'coursework2' AS assessment_name,
        coursework2 AS mark
    FROM raw_students
    WHERE coursework2 IS NOT NULL AND coursework2 <> ''

    UNION

    SELECT DISTINCT
        student_id,
        module_id,
        'coursework3' AS assessment_name,
        coursework3 AS mark
    FROM raw_students
    WHERE coursework3 IS NOT NULL AND coursework3 <> ''
);

CREATE TABLE BUILDING (
    building TEXT PRIMARY KEY,
    name TEXT
);

INSERT INTO BUILDING (building, name)
SELECT DISTINCT
    building,
    name
FROM raw_faculty;

CREATE TABLE ROOM (
    building TEXT,
    room TEXT,
    capacity INTEGER,
    PRIMARY KEY (building, room)
);

INSERT INTO ROOM (building, room, capacity)
SELECT DISTINCT
    building,
    room,
    capacity
FROM raw_faculty;
