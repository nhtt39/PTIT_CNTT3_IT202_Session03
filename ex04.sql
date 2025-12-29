CREATE DATABASE cntt3_gioi2;
USE cntt3_gioi2;

CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    date_of_birth DATE,
    email VARCHAR(100) UNIQUE
);

INSERT INTO Student VALUES
(1, 'Nguyen Hoang Nhat', '2003-05-10', 'nhat@gmail.com'),
(2, 'Nguyen Minh Duy', '2004-08-22', 'duy@gmail.com'),
(3, 'Ha Quang Huy', '2003-12-01', 'huy@gmail.com');

CREATE TABLE Subject (
    subject_id INT PRIMARY KEY,
    subject_name VARCHAR(100),
    credit INT CHECK (credit > 0)
);

INSERT INTO Subject VALUES
(101, 'Database Systems', 3),
(102, 'Web Programming', 4),
(103, 'Operating Systems', 3);

UPDATE Subject SET credit = 5 WHERE subject_id = 102;
UPDATE Subject SET subject_name = 'Advanced Database' WHERE subject_id = 101;

CREATE TABLE Enrollment (
    student_id INT,
    subject_id INT,
    enroll_date DATE,
    PRIMARY KEY (student_id, subject_id),
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (subject_id) REFERENCES Subject(subject_id)
);

INSERT INTO Enrollment VALUES
(1, 101, '2024-09-01'),
(1, 102, '2024-09-02'),
(2, 101, '2024-09-01');

SELECT * FROM Enrollment;
SELECT * FROM Enrollment WHERE student_id = 1;