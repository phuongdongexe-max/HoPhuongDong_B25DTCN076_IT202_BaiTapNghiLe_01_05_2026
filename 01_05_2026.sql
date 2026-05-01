CREATE DATABASE school_management;
USE school_management;

CREATE TABLE teachers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    salary DECIMAL(12, 2) NOT NULL CHECK (salary > 0)
);

CREATE TABLE courses (
    id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(150) NOT NULL,
    teacher_id INT NULL,
    credits INT NOT NULL CHECK (credits > 0),
    tuition_fee DECIMAL(12, 2) NOT NULL CHECK (tuition_fee >= 0),
    FOREIGN KEY (teacher_id) REFERENCES teachers(id)
);

CREATE TABLE students (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    date_of_birth DATE NOT NULL,
    gender ENUM('Nam', 'Nữ', 'Khác') NOT NULL
);

CREATE TABLE enrollments (
    id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    date DATE NOT NULL,
    score DECIMAL(4, 2) NULL CHECK (score IS NULL OR (score >= 0 AND score <= 10)),
    FOREIGN KEY (student_id) REFERENCES students(id),
    FOREIGN KEY (course_id) REFERENCES courses(id)
);

INSERT INTO teachers (full_name, salary) 
VALUES
    ('Nguyễn Văn An', 15000000),
    ('Trần Thị Bình', 18000000),
    ('Lê Minh Khoa', 20000000);

INSERT INTO courses (course_name, teacher_id, credits, tuition_fee) 
VALUES
    ('Lập trình Python IT', 1, 3, 3500000),
    ('Cơ sở dữ liệu IT', 1, 3, 3200000),
    ('Lập trình Java IT', 2, 4, 4000000),
    ('Toán rời rạc', 2, 3, 2800000),
    ('Kỹ năng mềm', 3, 2, 1500000),
    ('Trí tuệ nhân tạo IT', NULL, 4, 5000000);

INSERT INTO students (full_name, date_of_birth, gender) 
VALUES
    ('Phạm Thị Lan', '2003-05-12', 'Nữ'),
    ('Hoàng Văn Đức', '2003-08-22', 'Nam'),
    ('Ngô Thị Mai', '2004-01-15', 'Nữ'),
    ('Vũ Quang Huy', '2002-11-30', 'Nam'),
    ('Đặng Thị Thu', '2003-03-07', 'Nữ'),
    ('Bùi Văn Long', '2004-06-18', 'Nam'),
    ('Lý Thị Hoa', '2002-09-25', 'Nữ'),
    ('Trịnh Minh Tuấn', '2003-12-03', 'Nam'),
    ('Đinh Thị Yến', '2004-04-20', 'Nữ'),
    ('Cao Văn Bảo', '2002-07-14', 'Nam');

INSERT INTO enrollments (student_id, course_id, date, score) 
VALUES
    (1, 1, '2024-09-01', 8.5),
    (1, 2, '2024-09-01', 7.0),
    (2, 1, '2024-09-02', 9.0),
    (2, 3, '2024-09-02', 6.5),
    (3, 2, '2024-09-03', 8.0),
    (3, 4, '2024-09-03', 7.5),
    (4, 3, '2024-09-04', 5.5),
    (4, 5, '2024-09-04', 9.0),
    (5, 1, '2024-09-05', 7.0),
    (5, 6, '2024-09-05', 8.0),
    (6, 2, '2024-09-06', 6.0),
    (7, 3, '2024-09-07', 9.5),
    (8, 4, '2024-09-08', 7.0),
    (9, 6, '2024-09-09', NULL),
    (10, 5, '2024-09-10', NULL);

-- Caau 1: 
SELECT c.id as ma_khoa_hoc, c.course_name as ten_khoa_hoc, t.full_name as ten_giang_vien
FROM courses c
LEFT JOIN teachers t ON c.teacher_id = t.id;

-- Cau 2:
SELECT *
FROM students
WHERE YEAR(date_of_birth) = 2005;

-- Cau 3:
SELECT s.full_name as ten_sinh_vien, s.id as ma_sinh_vien, e.score as diem_thi
FROM enrollments e
JOIN students s ON e.student_id = s.id
JOIN courses  c ON e.course_id  = c.id
WHERE c.course_name = 'Lập trình Web'
ORDER BY e.score DESC;

-- Cau 4:
SELECT s.full_name as ten_sinh_vien, c.course_name as ten_khoa_hoc, t.full_name as ten_giang_vien
FROM enrollments e
JOIN students s on e.student_id = s.id
JOIN courses  c on e.course_id  = c.id
LEFT JOIN teachers t ON c.teacher_id = t.id
ORDER BY s.full_name;