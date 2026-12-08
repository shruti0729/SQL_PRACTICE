CREATE DATABASE company_project ;
USE company_project;
CREATE TABLE department (
department_id INT PRIMARY KEY ,
department_name VARCHAR(100) ,
Location VARCHAR(100)
);
CREATE TABLE employee(
employee_id INT PRIMARY KEY ,
employee_name VARCHAR(100),
email VARCHAR(100)UNIQUE ,
salary DECIMAL(10,2),
department_id INT,
 FOREIGN KEY(department_id)
 REFERENCES department(department_id)
 );
 CREATE TABLE project(
 project_id INT PRIMARY KEY ,
 project_name VARCHAR(100),
 budget DECIMAL(12,2)
 );
 CREATE TABLE employee_project(
 employee_id INT,
 project_id INT,
 assignment_date DATE,
  PRIMARY KEY (employee_id, project_id),
    FOREIGN KEY (employee_id)
        REFERENCES Employee(employee_id),
    FOREIGN KEY (project_id)
        REFERENCES Project(project_id)
);
SELECT * FROM department;
SELECT * FROM employee;
SELECT * FROM project;
SELECT * FROM employee_project;
INSERT INTO Department VALUES
(1, 'IT', 'Pune'),
(2, 'HR', 'Mumbai'),
(3, 'Finance', 'Nashik'),
(4, 'Marketing', 'Dhule');
SELECT * FROM department;
CREATE TABLE employee(
employee_id INT PRIMARY KEY ,
employee_name VARCHAR(100),
email VARCHAR(100)UNIQUE ,
salary DECIMAL(10,2),
department_id INT,
 FOREIGN KEY(department_id)
 REFERENCES department(department_id)
 );INSERT INTO Employee VALUES
(101, 'Aarav', 'aarav@gmail.com', 60000, 1),
(102, 'Priya', 'priya@gmail.com', 75000, 1),
(103, 'Rahul', 'rahul@gmail.com', 45000, 2),
(104, 'Sneha', 'sneha@gmail.com', 55000, 2),
(105, 'Karan', 'karan@gmail.com', 80000, 3),
(106, 'Neha', 'neha@gmail.com', 50000, 3),
(107, 'Rohan', 'rohan@gmail.com', 65000, 1),
(108, 'Anjali', 'anjali@gmail.com', 40000, 4);
DESCRIBE employee;
INSERT INTO Employee
(employee_id, employee_name, email, salary, department_id)
VALUES
(101, 'Aarav', 'aarav@gmail.com', 60000, 1),
(102, 'Priya', 'priya@gmail.com', 75000, 1),
(103, 'Rahul', 'rahul@gmail.com', 45000, 2),
(104, 'Sneha', 'sneha@gmail.com', 55000, 2),
(105, 'Karan', 'karan@gmail.com', 80000, 3),
(106, 'Neha', 'neha@gmail.com', 50000, 3),
(107, 'Rohan', 'rohan@gmail.com', 65000, 1),
(108, 'Anjali', 'anjali@gmail.com', 40000, 4);
SELECT * FROM Employee;
INSERT INTO Project VALUES
(201, 'E-Commerce App', 200000),
(202, 'HR Management', 100000),
(203, 'Banking System', 300000),
(204, 'Marketing Website', 80000);
SELECT * FROM projcet;
USE company_project;

SHOW TABLES;
SELECT * FROM Project;
INSERT INTO employee_project VALUES
(101, 201, '2025-01-10'),
(102, 201, '2025-01-10'),
(103, 202, '2025-02-15'),
(104, 202, '2025-02-15'),
(105, 203, '2025-03-01'),
(106, 203, '2025-03-01'),
(107, 201, '2025-03-10'),
(108, 204, '2025-04-01'),
(101, 203, '2025-04-10'),
(102, 204, '2025-04-15');
SELECT * FROM empolyee_project;
SHOW TABLES;
USE company_project;
SELECT * FROM employee_project;
SHOW KEYS FROM employee_project
WHERE Key_name = 'PRIMARY';
INSERT INTO employee_project
VALUES (101, 201, '2025-05-01');
SELECT * FROM employee_project
WHERE employee_id = 101
AND project_id = 201;