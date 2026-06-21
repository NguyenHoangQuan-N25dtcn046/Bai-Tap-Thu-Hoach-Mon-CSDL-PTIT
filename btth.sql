CREATE DATABASE manage_student_db;
USE manage_student_db;

CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100),
    tuition_fee DECIMAL(12, 2)
);

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    full_name VARCHAR(100),
    gender VARCHAR(10),
    age INT
);

CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    enroll_date DATE,
    score DECIMAL(4, 2),
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

INSERT INTO courses VALUES 
(1, 'Java', 5000000),
(2, 'Python', 4500000),
(3, 'MySQL', 3000000),
(4, 'ReactJS', 5500000),
(5, 'Testing', 3500000);

INSERT INTO students VALUES 
(1, 'Nguyen Toan Thang', 'Male', 20),
(2, 'Tran Thi Mai', 'Female', 19),
(3, 'Le Hoang Nam', 'Male', 21),
(4, 'Pham Minh Thu', 'Female', 22),
(5, 'Hoang Duc Kien', 'Male', 20),
(6, 'Vu Thu Ha', 'Female', 19),
(7, 'Do Anh Tu', 'Male', 23),
(8, 'Bui Phuong Linh', 'Female', 20),
(9, 'Dang Dinh Hung', 'Male', 21),
(10, 'Ngo Khanh Vy', 'Female', 22);

INSERT INTO enrollments VALUES 
(1, 1, 1, '2026-01-10', 8.5),
(2, 1, 3, '2026-01-15', 7.0),
(3, 2, 1, '2026-01-11', 9.0),
(4, 2, 2, '2026-02-01', 6.5),
(5, 3, 2, '2026-02-02', 8.0),
(6, 4, 4, '2026-01-20', 7.5),
(7, 4, 5, '2026-01-25', 8.2),
(8, 5, 1, '2026-01-12', 5.5),
(9, 5, 4, '2026-02-05', 9.5),
(10, 6, 3, '2026-01-18', 6.0),
(11, 7, 5, '2026-01-26', 7.8),
(12, 8, 2, '2026-02-03', 8.8),
(13, 8, 4, '2026-02-10', 4.5),
(14, 9, 1, '2026-01-14', 9.2),
(15, 10, 5, '2026-01-28', 7.0);

-- Câu 1
SELECT * FROM students;

-- Câu 2
SELECT full_name AS "Tên sinh viên", age AS "Tuổi" FROM students;

-- Câu 3
UPDATE students SET age = 22 WHERE student_id = 1;

-- Câu 4
DELETE FROM enrollments WHERE enrollment_id = 13;

-- Câu 5
SELECT COUNT(*) AS total_students FROM students;

-- Câu 6
SELECT MAX(score) AS highest_score, MIN(score) AS lowest_score, AVG(score) AS average_score FROM enrollments;

-- Câu 7
SELECT SUM(tuition_fee) AS total_tuition FROM courses;

-- Câu 8
SELECT c.course_name, COUNT(e.student_id) AS total_student FROM courses c LEFT JOIN enrollments e ON c.course_id = e.course_id GROUP BY c.course_name;

-- Câu 9
SELECT c.course_name, AVG(e.score) AS average_score FROM courses c JOIN enrollments e ON c.course_id = e.course_id GROUP BY c.course_name;

-- Câu 10
SELECT c.course_name FROM courses c JOIN enrollments e ON c.course_id = e.course_id GROUP BY c.course_name HAVING COUNT(e.student_id) > 2;

-- Câu 11
SELECT s.*, e.score FROM students s JOIN enrollments e ON s.student_id = e.student_id WHERE e.score = (SELECT MAX(score) FROM enrollments);

-- Câu 12
SELECT s.*, e.score FROM students s JOIN enrollments e ON s.student_id = e.student_id WHERE e.score = (SELECT MIN(score) FROM enrollments);

-- Câu 13
SELECT s.*, e.score FROM students s JOIN enrollments e ON s.student_id = e.student_id WHERE e.score > (SELECT AVG(score) FROM enrollments);

-- Câu 14
SELECT * FROM courses WHERE tuition_fee = (SELECT MAX(tuition_fee) FROM courses);

-- Câu 15
SELECT s.full_name, c.course_name, e.score FROM enrollments e JOIN students s ON e.student_id = s.student_id JOIN courses c ON e.course_id = c.course_id;

-- Câu 16
SELECT s.full_name, c.course_name, e.enroll_date FROM enrollments e JOIN students s ON e.student_id = s.student_id JOIN courses c ON e.course_id = c.course_id;

-- Câu 17
SELECT c.course_name, COUNT(e.student_id) AS total_student FROM courses c LEFT JOIN enrollments e ON c.course_id = e.course_id GROUP BY c.course_id, c.course_name;

-- Câu 18
SELECT c.course_name, AVG(e.score) AS average_score FROM courses c JOIN enrollments e ON c.course_id = e.course_id GROUP BY c.course_id, c.course_name;

-- Câu 19
SELECT c.course_name FROM courses c JOIN enrollments e ON c.course_id = e.course_id GROUP BY c.course_id, c.course_name HAVING COUNT(e.student_id) = (SELECT MAX(student_count) FROM (SELECT COUNT(student_id) AS student_count FROM enrollments GROUP BY course_id) AS temp);

-- Câu 20
SELECT s.full_name FROM students s JOIN enrollments e ON s.student_id = e.student_id GROUP BY s.student_id, s.full_name HAVING COUNT(e.course_id) = (SELECT MAX(course_count) FROM (SELECT COUNT(course_id) AS course_count FROM enrollments GROUP BY student_id) AS temp);

-- Câu 21
SELECT s.full_name, c.course_name, e.score FROM enrollments e JOIN students s ON e.student_id = s.student_id JOIN courses c ON e.course_id = c.course_id WHERE e.score > (SELECT AVG(score) FROM enrollments WHERE course_id = e.course_id);