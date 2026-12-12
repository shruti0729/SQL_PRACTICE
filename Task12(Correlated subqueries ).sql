SELECT
    e.employee_id,
    e.employee_name,
    e.salary,
    e.department_id
FROM employee e
WHERE e.salary = (
    SELECT MAX(e2.salary)
    FROM employee e2
    WHERE e2.department_id = e.department_id
);