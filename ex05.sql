CREATE DATABASE cntt3_ss02_xuatsac1;
USE cntt3_ss02_xuatsac1;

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

CREATE TABLE Score (
  student_id INT,
  subject_id INT,
  mid_score DECIMAL(3,1) CHECK (mid_score BETWEEN 0 AND 10),
  final_score DECIMAL(3,1) CHECK (final_score BETWEEN 0 AND 10),
  PRIMARY KEY (student_id, subject_id),
  FOREIGN KEY (student_id) REFERENCES Student(student_id),
  FOREIGN KEY (subject_id) REFERENCES Subject(subject_id)
);

INSERT INTO Score (student_id, subject_id, mid_score, final_score) VALUES
(1, 101, 7.5, 8.0),
(2, 101, 6.0, 7.0),
(1, 102, 8.0, 9.0);

UPDATE Score
SET final_score = 9.5
WHERE student_id = 2 AND subject_id = 101;

SELECT * FROM Score;

SELECT *
FROM Score
WHERE final_score >= 8;