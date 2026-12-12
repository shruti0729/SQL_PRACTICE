-- EXISTS and subqueries 
-- Find:
-- Projects with no assigned employees.
-- Departments with no employees.
-- Employees working on projects with a budget greater than ₹150,000
SELECT
    p.project_id,
    p.project_name
FROM project p
WHERE NOT EXISTS (
    SELECT 1
    FROM employee_project ep
    WHERE ep.project_id = p.project_id
);
SELECT
    d.department_id,
    d.department_name
FROM department d
WHERE NOT EXISTS (
    SELECT 1
    FROM employee e
    WHERE e.department_id = d.department_id
);
SELECT
    e.employee_id,
    e.employee_name
FROM employee e
WHERE EXISTS (
    SELECT 1
    FROM employee_project ep
    JOIN project p
        ON ep.project_id = p.project_id
    WHERE ep.employee_id = e.employee_id
      AND p.budget > 150000
);