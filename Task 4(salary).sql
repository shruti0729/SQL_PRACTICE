SELECT DATABASE();
USE company_project;
SELECT
    employee_name,
    salary,
    CASE
        WHEN salary >= 70000 THEN 'High Salary'
        WHEN salary BETWEEN 50000 AND 69999 THEN 'Medium Salary'
        ELSE 'Low Salary'
    END AS salary_category
FROM employee;