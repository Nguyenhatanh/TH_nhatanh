CREATE DATABASE thao_tac_voi_du_lieu_trong_bang;
USE thao_tac_voi_du_lieu_trong_bang;

CREATE TABLE Student (
student_id INT Primary Key auto_increment,
fullname VARCHAR(100) NOT NULL UNIQUE,
date_of_birth DATE NOT NULL,
sex BIT DEFAULT 1, 
phone VARCHAR(11) NOT NULL UNIQUE,
address VARCHAR(150) NOT NULL, 
point INT NOT NULL CHECK(point>=0) DEFAULT 100

);

INSERT INTO Student (fullname, date_of_birth, sex, phone, address, point) VALUES
('Nguyen Van A', '2004-02-14', 1, '0935633687', 'Ha Noi', 95),
('Tran Thi B', '2005-05-20', 0, '0916637995','Thanh Hoa',36),
('Le Van C', '2003-09-10', 1, '0912345680', 'Nam Dinh', 72),
('Pham Thi D', '2004-01-01', 0, '0912345681', 'Ha Noi', 66),
('Le Van CG', '2003-12-12', 1, '0912345682', 'Da Nang', 40),
('Hoang Thi N', '2004-07-08', 0, '0912345683', 'Hue', 81),
('Bui Xuan K', '2005-03-03', 1, '0912345684', 'Ha Noi', 55),
('Vu Thi H', '2003-05-18', 0, '0912345685', 'HCM', 90),
('Ngo Van D', '2004-08-08', 1, '0912345686', 'HCM', 25),
('Do Linh B', '2005-11-11', 0, '0912345687', 'Hai Duong', 78);

UPDATE Student
SET point = 60
WHERE sex = 1;

DELETE FROM Student
WHERE point < 30;

SELECT student_id, fullname, sex, point FROM Student;

SELECT fullname, date_of_birth, sex, point FROM Student
WHERE point >= 80;









