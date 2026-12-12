SELECT
    d.department_name,

    COUNT(e.employee_id) AS total_employees,

    SUM(CASE
        WHEN e.salary >= 70000 THEN 1
        ELSE 0
    END) AS high_salary_count,

    SUM(CASE
        WHEN e.salary >= 50000 AND e.salary < 70000 THEN 1
        ELSE 0
    END) AS medium_salary_count,

    SUM(CASE
        WHEN e.salary < 50000 THEN 1
        ELSE 0
    END) AS low_salary_count

FROM department d
LEFT JOIN employee e
    ON d.department_id = e.department_id

GROUP BY d.department_id, d.department_name;