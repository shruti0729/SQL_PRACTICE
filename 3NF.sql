USE normalization_practice;CREATE TABLE instructors (
    instructor_id INT PRIMARY KEY,
    instructor_name VARCHAR(50)
);
INSERT INTO instructors VALUES
(201, 'Patil'),
(202, 'Sharma');
CREATE TABLE enrollment_3nf (
    student_id INT,
    course_id INT,
    instructor_id INT,

    PRIMARY KEY (student_id, course_id),

    FOREIGN KEY (student_id)
        REFERENCES students(student_id),

    FOREIGN KEY (course_id)
        REFERENCES courses(course_id),

    FOREIGN KEY (instructor_id)
        REFERENCES instructors(instructor_id)
);
INSERT INTO enrollment_3nf VALUES
(1, 101, 201),
(1, 102, 201),
(2, 103, 202),
(2, 101, 202);
SELECT * FROM students;
SELECT * FROM courses;
SELECT * FROM instructors;
SELECT * FROM enrollment_3nf;