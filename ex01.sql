CREATE DATABASE cntt3_kha1;
USE cntt3_kha1;

CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    date_of_birth DATE,
    email VARCHAR(100) UNIQUE
);
INSERT INTO Student (student_id, full_name, date_of_birth, email) VALUES
(1, 'Nguyen Hoang Nhat', '2003-05-10', 'nhat@gmail.com'),
(2, 'Nguyen Minh Duy', '2004-08-22', 'duy@gmail.com'),
(3, 'Ha Quang Huy', '2003-12-01', 'huy@gmail.com');

SELECT * FROM Student;

SELECT student_id, full_name FROM Student;
