CREATE DATABASE cntt3_gioi1;
USE cntt3_gioi1;

CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    date_of_birth DATE,
    email VARCHAR(100) UNIQUE
);

CREATE TABLE Subject (
    subject_id INT PRIMARY KEY,
    subject_name VARCHAR(100) NOT NULL,
    credit INT CHECK (credit > 0)
);

INSERT INTO Student (student_id, full_name, date_of_birth, email) VALUES
(1, 'Nguyen Hoang Nhat', '2002-01-15', 'nhat@gmail.com'),
(2, 'Nguyen Minh Duy', '2001-05-20', 'duy@gmail.com'),
(3, 'Ha Quang Huy', '2000-09-10', 'huy@gmail.com'),
(5, 'Trinh Khhac Hung', '2003-03-25', 'hung@gmail.com');

INSERT INTO Subject (subject_id, subject_name, credit) VALUES
(1, 'Toán học', 3),
(2, 'Lập trình C', 4),
(3, 'Cơ sở dữ liệu', 3);

UPDATE Subject
SET credit = 5
WHERE subject_id = 2;

UPDATE Subject
SET subject_name = 'Lập trình C nâng cao'
WHERE subject_id = 2;

SELECT * FROM Subject;