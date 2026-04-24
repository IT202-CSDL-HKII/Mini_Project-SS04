CREATE DATABASE dtb_online_learning;
USE dtb_online_learning;

CREATE TABLE student (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    student_name VARCHAR(255) NOT NULL,
    dob DATE NOT NULL,
    email VARCHAR(255) UNIQUE
);

CREATE TABLE teacher (
    teacher_id INT PRIMARY KEY AUTO_INCREMENT,
    teacher_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE
);

CREATE TABLE course (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(255) NOT NULL,
    teacher_id INT,
    course_description TEXT,
    course_session INT CHECK (course_session >= 1),
    FOREIGN KEY (teacher_id) REFERENCES teacher(teacher_id)
);

CREATE TABLE enrollment (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enrollment_date DATE DEFAULT (CURDATE()),
    UNIQUE (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES student(student_id),
    FOREIGN KEY (course_id) REFERENCES course(course_id)
);

CREATE TABLE score (
    score_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    mid_score DECIMAL(4,2) CHECK (mid_score >= 0 AND mid_score <= 10),
    final_score DECIMAL(4,2) CHECK (final_score >= 0 AND final_score <= 10),
    UNIQUE (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES student(student_id),
    FOREIGN KEY (course_id) REFERENCES course(course_id)
);

INSERT INTO student (student_name, dob, email) 
VALUES
('Nguyen Van A', '2002-05-10', 'vana@example.com'),
('Tran Thi B', '2001-09-20', 'thib@example.com'),
('Le Van C', '2003-01-15', 'vanc@example.com'),
('Pham Thi D', '2002-12-01', 'thid@example.com'),
('Hoang Van E', '2000-07-07', 'vane@example.com');

INSERT INTO teacher (teacher_name, email) 
VALUES
('Thầy Tuấn', 'tuan.teacher@example.com'),
('Thầy Nguyên', 'nguyen.teacher@example.com'),
('Thầy Đạo', 'dao.teacher@example.com'),
('Cô Phương', 'phuong.teacher@example.com'),
('Cô Vân', 'van.teacher@example.com');

INSERT INTO course (course_name, course_description, course_session, teacher_id) 
VALUES
('SQL Cơ bản', 'Học SQL từ đầu', 10, 1),
('Java Căn bản', 'Khóa học Java', 12, 2),
('Python nâng cao', 'Phân tích dữ liệu với Python', 15, 3),
('Hệ quản trị CSDL', 'Lý thuyết và thực hành CSDL', 8, 4),
('Web Development', 'Xây dựng website với HTML/CSS/JS', 20, 5);

INSERT INTO enrollment (student_id, course_id, enrollment_date) 
VALUES
(1, 1, '2026-04-01'),
(2, 1, '2026-04-02'),
(3, 2, '2026-04-03'),
(4, 3, '2026-04-04'),
(5, 4, '2026-04-05');

INSERT INTO score (student_id, course_id, mid_score, final_score) 
VALUES
(1, 1, 8, 9),
(2, 1, 7, 8),
(3, 2, 6, 7),
(4, 3, 9, 9.5),
(5, 4, 5.5, 6);

UPDATE student 
SET email = 'vana_new@example.com' 
WHERE student_id = 1;

UPDATE course 
SET course_description = 'Khóa học SQL nâng cao' 
WHERE course_id = 1;

UPDATE score 
SET final_score = 9.8 
WHERE score_id = 1;

DELETE FROM enrollment 
WHERE enrollment_id = 1;

DELETE FROM score 
WHERE score_id = 1;

SELECT * FROM student;
SELECT * FROM teacher;
SELECT * FROM course;
SELECT * FROM enrollment;
SELECT * FROM score;
