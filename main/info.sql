DROP DATABASE IF EXISTS dars1_students_courses;
CREATE DATABASE dars1_students_courses;
USE dars1_students_courses;

-- Tables

CREATE TABLE students (
    student_id   INT PRIMARY KEY AUTO_INCREMENT,
    name          VARCHAR(50)  NOT NULL,
    age         INT          NOT NULL,
    city       VARCHAR(50)  NOT NULL,
    birth_date   DATE         NOT NULL
);

CREATE TABLE courses (
    course_id    INT PRIMARY KEY AUTO_INCREMENT,
    student_id   INT          NOT NULL,
    сourse_name    VARCHAR(50)  NOT NULL,
    score         INT          NOT NULL,
    FOREIGN KEY (student_id) REFERENCES students(student_id)
);

-- Test results

INSERT INTO students (name, age, city, birth_date) VALUES
('Alisher',   17, 'Xorazm',  '2009-06-17'),
('Shahzoda',  18, 'Namangan', '2008-09-12'),
('Dilnoza',   19, 'Xorazm',  '2007-03-05'),
('Sardor',    20, 'Toshkent', '2006-11-22'),
('Mohira',    21, 'Buxoro',  '2005-01-30'),
('Shoira',    22, 'Samarqand','2004-07-14'),
('Bekzod',    23, 'Andijon', '2003-04-18'),
('Sevara',    24, 'Xorazm',  '2002-02-25'),
('Jamshid',   25, 'Toshkent','2001-12-10'),
('Shahlo',    26, 'Toshkent','2000-08-03'),
('Shavkat',   27, 'Samarqand','1999-05-19'),
('Gulnoro',   28, 'Samarqand','1998-10-27');

INSERT INTO courses (student_id, сourse_name, score) VALUES
(1,  'Mathf', 95),
()


-- 1. INDEX: 
CREATE INDEX idx_student_id ON students(student_id);

-- Test:
SHOW INDEX FROM students;


-- 2. ORDER BY: 
SELECT t.name, k.сourse_name, k.score
FROM students t
JOIN courses k ON t.student_id = k.student_id
ORDER BY k.score DESC;

SELECT t.name, k.сourse_name, k.score
FROM students t
JOIN courses k ON t.student_id = k.student_id
ORDER BY k.score ASC;


-- 3. OFFSET va LIMIT: 
SELECT *
FROM students
ORDER BY student_id
LIMIT 10 OFFSET 4;


-- 4. GROUP BY: 
SELECT city, COUNT(*) AS students_soni
FROM students
GROUP BY city;


-- 5. AS: 
SELECT name, birth_date AS tug_ilgan_sana
FROM students;


-- 6. UNION:
SELECT t.name, k.сourse_name
FROM students t
JOIN courses k ON t.student_id = k.student_id
WHERE k.сourse_name = 'Matematika'

UNION

SELECT t.name, k.сourse_name
FROM students t
JOIN courses k ON t.student_id = k.student_id
WHERE k.сourse_name = 'Fizika';


-- 7. HAVING: 
SELECT сourse_name, AVG(score) AS ortacha_score
FROM courses
GROUP BY сourse_name
HAVING AVG(score) > 80;


-- 9. BETWEEN, OR, AND: 
SELECT t.name, t.city, k.сourse_name, k.score
FROM students t
JOIN courses k ON t.student_id = k.student_id
WHERE (k.score BETWEEN 70 AND 90)
   OR (t.city = 'Toshkent');


-- 10. LIKE: 
SELECT *
FROM students
WHERE name LIKE 'sh%'
   OR name LIKE '%sh';



-- 2-VAZIFA:

DROP DATABASE IF EXISTS dars2_talaba_oqituvchi;
CREATE DATABASE dars2_talaba_oqituvchi;
USE dars2_talaba_oqituvchi;

-- JADVALLAR

CREATE TABLE students (
    student_id   INT PRIMARY KEY AUTO_INCREMENT,
    name          VARCHAR(50) NOT NULL,
    age         INT         NOT NULL,
    city       VARCHAR(50) NOT NULL
);

CREATE TABLE oqituvchilar (
    teacher_id   INT PRIMARY KEY AUTO_INCREMENT,
    name          VARCHAR(50) NOT NULL,
    city       VARCHAR(50) NOT NULL
);

CREATE TABLE courses (
    course_id    INT PRIMARY KEY AUTO_INCREMENT,
    сourse_name    VARCHAR(50) NOT NULL,
    teacher_id   INT NOT NULL,
    student_id   INT NOT NULL,
    score         INT NOT NULL,
    FOREIGN KEY (teacher_id) REFERENCES oqituvchilar(teacher_id),
    FOREIGN KEY (student_id) REFERENCES students(student_id)
);


INSERT INTO students (name, age, city) VALUES
('Aziz',      19, 'Toshkent'),
('Shavkat',   22, 'Samarqand'),
('Dilnoza',   20, 'Xorazm'),
('Sardor',    24, 'Toshkent'),
('Mohira',    18, 'Buxoro'),
('Shoira',    21, 'Samarqand'),
('Bekzod',    23, 'Andijon'),
('Sevara',    20, 'Xorazm'),
('Jamshid',   25, 'Toshkent'),
('Shahzoda',  19, 'Namangan'),
('Shaxlo',    22, 'Toshkent'),
('Gulnoro',   20, 'Samarqand');

INSERT INTO oqituvchilar (name, city) VALUES
('Rustam',    'Toshkent'),
('Sobir',     'Samarqand'),
('Roziya',    'Buxoro'),
('Ravshan',   'Andijon'),
('Karim',     'Toshkent'),
('Robiya',    'Xorazm');

INSERT INTO courses (сourse_name, teacher_id, student_id, score) VALUES
('Matematika', 1, 1, 88),
('Matematika', 1, 2, 92),
('Fizika',     2, 3, 79),
('Fizika',     2, 4, 95),
('Kimyo',      3, 5, 60),
('Kimyo',      3, 6, 85),
('Biologiya',  4, 7, 90),
('Biologiya',  4, 8, 99),
('Tarix',      5, 9, 70),
('Tarix',      5, 10, 65),
('Matematika', 1, 3, 91),
('Fizika',     2, 5, 87);


-- 1. INDEX: 
CREATE INDEX idx_student_id ON students(student_id);
CREATE INDEX idx_teacher_id ON oqituvchilar(teacher_id);

-- TEKSHIRISH:
SHOW INDEX FROM students;
SHOW INDEX FROM oqituvchilar;



SELECT сourse_name, name, score
FROM (
    SELECT
        k.сourse_name,
        t.name,
        k.score,
        ROW_NUMBER() OVER (PARTITION BY k.сourse_name ORDER BY k.score DESC) AS o_rin
    FROM courses k
    JOIN students t ON k.student_id = t.student_id
) AS reyting
WHERE o_rin <= 10
ORDER BY сourse_name, score DESC;


-- 3. GROUP BY va HAVING: 
SELECT t.name AS talaba_namei, AVG(k.score) AS ortacha_score
FROM courses k
JOIN students t ON k.student_id = t.student_id
GROUP BY t.student_id, t.name
HAVING AVG(k.score) > 85;


-- 4. UNION va AS: 
SELECT name, city, 'talaba' AS shaxs_turi
FROM students

UNION

SELECT name, city, 'oqituvchi' AS shaxs_turi
FROM oqituvchilar;


-- 5. BETWEEN, OR, AND:
FROM students
WHERE (age BETWEEN 18 AND 25)
   OR (city = 'Samarqand' OR city = 'Xorazm');


-- 6. LIKE: 
SELECT *
FROM students
WHERE name LIKE '%o';

-- 6. LIKE: 
FROM oqituvchilar
WHERE name LIKE 'r%';


-- 7. OFFSET va LIMIT: 
SELECT *
FROM oqituvchilar
ORDER BY teacher_id
LIMIT 5 OFFSET 19;
-- 1. INDEX: 
CREATE INDEX idx_student_id ON students(student_id);

-- TEKSHIRISH:
SHOW INDEX FROM students;


-- 2. ORDER BY
SELECT t.name, k.сourse_name, k.score
FROM students t
JOIN courses k ON t.student_id = k.student_id
ORDER BY k.score DESC;

SELECT t.name, k.сourse_name, k.score
FROM students t
JOIN courses k ON t.student_id = k.student_id
ORDER BY k.score ASC;


-- 3. OFFSET va LIMIT:
SELECT *
FROM students
ORDER BY student_id
LIMIT 10 OFFSET 4;


-- 4. GROUP BY
SELECT city, COUNT(*) AS students_soni
FROM students
GROUP BY city;


-- 5. AS:
SELECT name, birth_date AS tug_ilgan_sana
FROM students;


-- 6. UNION:
SELECT t.name, k.сourse_name
FROM students t
JOIN courses k ON t.student_id = k.student_id
WHERE k.сourse_name = 'Matematika'

UNION

SELECT t.name, k.сourse_name
FROM students t
JOIN courses k ON t.student_id = k.student_id
WHERE k.сourse_name = 'Fizika';


-- 7. HAVING: 
SELECT сourse_name, AVG(score) AS ortacha_score
FROM courses
GROUP BY сourse_name
HAVING AVG(score) > 80;


-- 9. BETWEEN
SELECT t.name, t.city, k.сourse_name, k.score
FROM students t
JOIN courses k ON t.student_id = k.student_id
WHERE (k.score BETWEEN 70 AND 90)
OR (t.city = 'Toshkent');

-- 10. LIKE:
SELECT *
FROM students
WHERE name LIKE 'sh%'
OR name LIKE '%sh';

-- 2-VAZIFA

DROP DATABASE IF EXISTS dars2_talaba_oqituvchi;
CREATE DATABASE dars2_talaba_oqituvchi;
USE dars2_talaba_oqituvchi;

-- JADVALLAR

CREATE TABLE students (
    student_id   INT PRIMARY KEY AUTO_INCREMENT,
    name          VARCHAR(50) NOT NULL,
    age         INT         NOT NULL,
    city       VARCHAR(50) NOT NULL
);

CREATE TABLE oqituvchilar (
    teacher_id   INT PRIMARY KEY AUTO_INCREMENT,
    name          VARCHAR(50) NOT NULL,
    city       VARCHAR(50) NOT NULL
);

CREATE TABLE courses (
    course_id    INT PRIMARY KEY AUTO_INCREMENT,
    сourse_name    VARCHAR(50) NOT NULL,
    teacher_id   INT NOT NULL,
    student_id   INT NOT NULL,
    score         INT NOT NULL,
    FOREIGN KEY (teacher_id) REFERENCES oqituvchilar(teacher_id),
    FOREIGN KEY (student_id) REFERENCES students(student_id)
);

-- TEST MA'LUMOTLARI 
INSERT INTO students (name, age, city) VALUES
('Shaxlo',    22, 'Toshkent'),
('Aziz',      19, 'Toshkent'),
('Sardor',    24, 'Toshkent'),
('Mohira',    18, 'Buxoro'),
('Shoira',    21, 'Samarqand'),
('Bekzod',    23, 'Andijon'),
('Sevara',    20, 'Xorazm'),
('Dilnoza',   20, 'Xorazm'),
('Jamshid',   25, 'Toshkent'),
('Shahzoda',  19, 'Namangan'),
('Gulnoro',   20, 'Samarqand');
('Shavkat',   22, 'Samarqand'),

INSERT INTO oqituvchilar (name, city) VALUES
('Sobir',     'Samarqand'),
('Roziya',    'Buxoro'),
('Rustam',    'Toshkent'),
('Karim',     'Toshkent'),
('Robiya',    'Xorazm');
('Ravshan',   'Andijon'),

INSERT INTO courses (сourse_name, teacher_id, student_id, score) VALUES
('Matematika', 1, 1, 88),
('Matematika', 1, 2, 92),
('Fizika',     2, 3, 79),
('Fizika',     2, 4, 95),
('Kimyo',      3, 5, 60),
('Kimyo',      3, 6, 85),
('Biologiya',  4, 7, 90),
('Biologiya',  4, 8, 99),
('Tarix',      5, 9, 70),
('Tarix',      5, 10, 65),
('Matematika', 1, 3, 91),
('Fizika',     2, 5, 87);


-- 1. INDEX: student_id va teacher_id ustunlarini indekslash
CREATE INDEX idx_student_id ON students(student_id);
CREATE INDEX idx_teacher_id ON oqituvchilar(teacher_id);

-- TEKSHIRISH:
SHOW INDEX FROM students;
SHOW INDEX FROM oqituvchilar;

-- 2. 
SELECT сourse_name, name, score
FROM (
    SELECT
        k.сourse_name,
        t.name,
        k.score,
        ROW_NUMBER() OVER (PARTITION BY k.сourse_name ORDER BY k.score DESC) AS o_rin
    FROM courses k
    JOIN students t ON k.student_id = t.student_id
) AS reyting
WHERE o_rin <= 10
ORDER BY сourse_name, score DESC;

-- 3.
SELECT t.name AS talaba_namei, AVG(k.score) AS ortacha_score
FROM courses k
JOIN students t ON k.student_id = t.student_id
GROUP BY t.student_id, t.name
HAVING AVG(k.score) > 85;

-- 4.
SELECT name, city, 'talaba' AS shaxs_turi
FROM students

UNION

SELECT name, city, 'oqituvchi' AS shaxs_turi
FROM oqituvchilar;

-- 5.
SELECT *
FROM students
WHERE (age BETWEEN 18 AND 25)
OR (city = 'Samarqand' OR city = 'Xorazm');

-- 6. LIKE: 
SELECT *
FROM students
WHERE name LIKE '%o';

-- 6. 
SELECT *
FROM oqituvchilar
WHERE name LIKE 'r%';

-- 7. 
SELECT *
FROM oqituvchilar
ORDER BY teacher_id
LIMIT 5 OFFSET 19;