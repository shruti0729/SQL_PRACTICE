USE normalization_practice;
CREATE TABLE students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50)
);
INSERT INTO students VALUES
(1, 'Amit'),
(2, 'Neha');
CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(50)
);
INSERT INTO courses VALUES 
(101, 'Java'),
(102, 'SQL'),
(103, 'Python');
SELECT * FROM students ;
SELECT * FROM courses ; 
CREATE TABLE enrollment (
    student_id INT,
    course_id INT,
    instructor VARCHAR(50),

    PRIMARY KEY (student_id, course_id),

    FOREIGN KEY (student_id)
        REFERENCES students(student_id),

    FOREIGN KEY (course_id)
        REFERENCES courses(course_id)
);

INSERT INTO enrollment VALUES
(1, 101, 'Patil'),
(1, 102, 'Patil'),
(2, 103, 'Sharma'),
(2, 101, 'Sharma');
SELECT * FROM enrollment ;
