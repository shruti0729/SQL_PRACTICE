SELECT * FROM department;
INSERT INTO employee
(employee_id, employee_name, email, salary, department_id)
VALUES
(109, 'Amit', 'amit@gmail.com', 50000, 99);
INSERT INTO employee
(employee_id, employee_name, email, salary, department_id)
VALUES
(109, 'Amit', 'aarav@gmail.com', 50000, 1);
ALTER TABLE employee
ADD CONSTRAINT chk_salary_positive
CHECK (salary > 0);
INSERT INTO employee
(employee_id, employee_name, email, salary, department_id)
VALUES
(109, 'Amit', 'amit@gmail.com', -5000, 1);
SELECT * FROM employee;
SHOW CREATE TABLE employee;
SHOW CREATE TABLE employee;