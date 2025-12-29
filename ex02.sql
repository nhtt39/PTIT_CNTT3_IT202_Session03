CREATE DATABASE cntt3_kha2;
USE cntt3_kha2;

CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    date_of_birth DATE,
    email VARCHAR(100) UNIQUE
);

INSERT INTO Student (student_id, full_name, date_of_birth, email) VALUES
(1, 'Nguyen Hoang Nhat', '2002-01-15', 'nhat@gmail.com'),
(2, 'Nguyen Minh Duy', '2001-05-20', 'duy@gmail.com'),
(3, 'Ha Quang Huy', '2000-09-10', 'huy@gmail.com'),
(5, 'Trinh Khhac Hung', '2003-03-25', 'hung@gmail.com');

UPDATE Student
SET email = 'huy_new@gmail.com'
WHERE student_id = 3;

UPDATE Student
SET date_of_birth = '2001-06-01'
WHERE student_id = 2;

DELETE FROM Student
WHERE student_id = 5;

SELECT * FROM Student;