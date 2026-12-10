SELECT
    e.employee_id,
    e.employee_name
FROM employee e
WHERE EXISTS (
    SELECT 1
    FROM employee_project ep
    WHERE ep.employee_id = e.employee_id
);
SELECT
    e.employee_id,
    e.employee_name
FROM employee e
WHERE NOT EXISTS (
    SELECT 1
    FROM employee_project ep
    WHERE ep.employee_id = e.employee_id
);
SELECT * FROM employee_project;
DELETE FROM employee_project
WHERE employee_id = 108;
SELECT
    e.employee_id,
    e.employee_name
FROM employee e
WHERE EXISTS (
    SELECT 1
    FROM employee_project ep
    WHERE ep.employee_id = e.employee_id
);
SELECT
    e.employee_id,
    e.employee_name
FROM employee e
WHERE NOT EXISTS (
    SELECT 1
    FROM employee_project ep
    WHERE ep.employee_id = e.employee_id
);
