CREATE TABLE students (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50),
    age INT,
    major VARCHAR(50),
    gpa DECIMAL(3,2)
);
CREATE TABLE scholarships (
    id SERIAL PRIMARY KEY,
    student_id INT,
    name VARCHAR(50),
    amount DECIMAL(10,2),
    year INT,
    FOREIGN KEY (student_id) REFERENCES students(id)
);
-- Insert dữ liệu vào bảng students
INSERT INTO students (name, age, major, gpa) VALUES
('An', 20, 'CNTT', 3.5),
('Bình', 21, 'Toán', 3.2),
('Cường', 22, 'CNTT', 3.8),
('Dũng', 20, 'Vật lý', 3.0),
('Em', 21, 'CNTT', 2.9);

-- Insert dữ liệu vào bảng scholarships
INSERT INTO scholarships (student_id, name, amount, year) VALUES
(1, 'Học bổng xuất sắc', 1000, 2025),
(3, 'Học bổng xuất sắc', 1200, 2025),
(2, 'Học bổng khuyến khích', 500, 2025),
(4, 'Học bổng khuyến khích', 400, 2025);
-- 1. Thêm học bổng mới cho sinh viên "Em" với tên "Học bổng khuyến khích" và giá trị 450 cho năm 2025
INSERT INTO scholarships (student_id, name, amount, year) 
VALUES (5, 'Học bổng khuyến khích', 450, 2025);
-- 2. Cập nhật GPA của sinh viên có học bổng "Học bổng xuất sắc" lên 4.0
UPDATE students
SET gpa = 4.0
WHERE id IN (
    SELECT student_id 
    FROM scholarships 
    WHERE name = 'Học bổng xuất sắc'
);
select * from students
-- 3. Xóa các học bổng của sinh viên có GPA < 3.0
DELETE FROM scholarships
WHERE student_id IN (
    SELECT id 
    FROM students 
    WHERE gpa < 3.0
);
-- 4. Liệt kê tên sinh viên, chuyên ngành, tên học bổng và số tiền của các học bổng năm 2025, sắp xếp theo số tiền giảm dần
SELECT 
    students.name AS ten_sinh_vien,
    students.major AS chuyen_nganh,
    scholarships.name AS ten_hoc_bong,
    scholarships.amount AS so_tien
FROM students
 JOIN scholarships ON students.id = scholarships.student_id
WHERE scholarships.year = 2025
ORDER BY scholarships.amount DESC;


-- 5. Liệt kê các sinh viên có nhiều hơn 1 học bổng (sử dụng GROUP BY và HAVING)
SELECT 
    students.id,
    students.name,
    students.major,
    COUNT(scholarships.id) AS so_luong_hoc_bong
FROM students
INNER JOIN scholarships ON students.id = scholarships.student_id
GROUP BY students.id, students.name, students.major
HAVING COUNT(scholarships.id) > 1;


-- 6. Liệt kê sinh viên có tên chứa chữ 'C' và nhận học bổng > 1000
SELECT DISTINCT
    students.id,
    students.name,
    students.age,
    students.major,
    students.gpa,
    scholarships.name AS ten_hoc_bong,
    scholarships.amount
FROM students
INNER JOIN scholarships ON students.id = scholarships.student_id
WHERE students.name LIKE '%C%'
AND scholarships.amount > 1000;


-- 7. Hiển thị 2 sinh viên đầu tiên theo GPA giảm dần, sử dụng LIMIT/OFFSET
SELECT 
    students.id,
    students.name,
    students.age,
    students.major,
    students.gpa
FROM students
ORDER BY students.gpa DESC
LIMIT 2 OFFSET 0;