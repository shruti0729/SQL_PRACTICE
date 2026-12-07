CREATE DATABASE normalization_practice;
USE normalization_practice;
CREATE TABLE student_1nf (
    student_id INT,
    student_name VARCHAR(50),
    course VARCHAR(50),
    instructor VARCHAR(50),
    PRIMARY KEY (student_id, course)
);
INSERT INTO student_1nf VALUES 
(1, 'Amit', 'Java', 'Patil'),
(1, 'Amit', 'SQL', 'Patil'),
(2, 'Neha', 'Python', 'Sharma'),
(2, 'Neha', 'Java', 'Sharma');

SELECT * FROM student_1nf; 