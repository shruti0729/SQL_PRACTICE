USE company_project;
SELECT * FROM employee_project;
SELECT
e.employee_id,
e.employee_name,
e.salary,
e.department_id
FROM employee e 
WHERE e.salary >(
SELECT AVG(e2.salary)
FROM employee e2 
WHERE e2.department_id = e.department_id
);
SELECT
    e.employee_id,
    e.employee_name,
    e.salary,
    e.department_id
FROM employee e
WHERE e.salary > (
    SELECT MIN(e2.salary)
    FROM employee e2
    WHERE e2.department_id = e.department_id
);
SELECT
    d.department_id,
    d.department_name
FROM department d
WHERE EXISTS (
    SELECT 1
    FROM employee e
    WHERE e.department_id = d.department_id
    AND e.salary > 70000
);
