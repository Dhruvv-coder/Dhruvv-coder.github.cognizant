-- Student Management Database (standard SQL; works in MySQL/PostgreSQL/SQLite with minor syntax changes)

-- 1. Schema
CREATE TABLE departments (
    dept_id   INTEGER PRIMARY KEY,
    dept_name VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE students (
    student_id INTEGER PRIMARY KEY,
    name       VARCHAR(100) NOT NULL,
    dept_id    INTEGER NOT NULL,
    cgpa       DECIMAL(4,2) CHECK (cgpa BETWEEN 0 AND 10),
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

CREATE TABLE courses (
    course_id INTEGER PRIMARY KEY,
    title     VARCHAR(100) NOT NULL,
    credits   INTEGER NOT NULL
);

CREATE TABLE enrollments (
    student_id INTEGER NOT NULL,
    course_id  INTEGER NOT NULL,
    marks      INTEGER CHECK (marks BETWEEN 0 AND 100),
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id)  REFERENCES courses(course_id)
);

-- 2. Sample data
INSERT INTO departments VALUES (1, 'CSE'), (2, 'IT');

INSERT INTO students VALUES
 (1, 'Aarav', 1, 8.70),
 (2, 'Diya',  1, 9.10),
 (3, 'Kabir', 2, 7.90),
 (4, 'Meera', 2, 8.40);

INSERT INTO courses VALUES
 (101, 'Data Structures', 4),
 (102, 'Database Systems', 3),
 (103, 'Web Development', 3);

INSERT INTO enrollments VALUES
 (1, 101, 82), (1, 102, 90), (2, 101, 95), (2, 103, 88),
 (3, 102, 70), (3, 103, 75), (4, 101, 85), (4, 102, 80);

-- 3. Queries

-- a) Students with their department (JOIN)
SELECT s.name, d.dept_name, s.cgpa
FROM students s
JOIN departments d ON d.dept_id = s.dept_id
ORDER BY s.cgpa DESC;

-- b) Average CGPA per department (GROUP BY / HAVING)
SELECT d.dept_name, ROUND(AVG(s.cgpa), 2) AS avg_cgpa, COUNT(*) AS total_students
FROM students s
JOIN departments d ON d.dept_id = s.dept_id
GROUP BY d.dept_name
HAVING AVG(s.cgpa) > 8;

-- c) Average marks per course (multi-table JOIN)
SELECT c.title, ROUND(AVG(e.marks), 1) AS avg_marks
FROM enrollments e
JOIN courses c ON c.course_id = e.course_id
GROUP BY c.title;

-- d) Students scoring above the overall average marks (subquery)
SELECT s.name, ROUND(AVG(e.marks), 1) AS avg_marks
FROM students s
JOIN enrollments e ON e.student_id = s.student_id
GROUP BY s.name
HAVING AVG(e.marks) > (SELECT AVG(marks) FROM enrollments);

-- e) Rank students within each department (window function)
SELECT d.dept_name, s.name, s.cgpa,
       RANK() OVER (PARTITION BY d.dept_name ORDER BY s.cgpa DESC) AS dept_rank
FROM students s
JOIN departments d ON d.dept_id = s.dept_id;

-- f) Topper in each course
SELECT c.title, s.name, e.marks
FROM enrollments e
JOIN students s ON s.student_id = e.student_id
JOIN courses  c ON c.course_id  = e.course_id
WHERE e.marks = (SELECT MAX(marks) FROM enrollments WHERE course_id = e.course_id);

-- g) View for reuse
CREATE VIEW student_report AS
SELECT s.student_id, s.name, d.dept_name, COUNT(e.course_id) AS courses_taken,
       ROUND(AVG(e.marks), 1) AS avg_marks
FROM students s
JOIN departments d ON d.dept_id = s.dept_id
LEFT JOIN enrollments e ON e.student_id = s.student_id
GROUP BY s.student_id, s.name, d.dept_name;

SELECT * FROM student_report;

-- h) Update and delete examples
UPDATE students SET cgpa = 9.00 WHERE student_id = 1;
DELETE FROM enrollments WHERE student_id = 3 AND course_id = 103;
