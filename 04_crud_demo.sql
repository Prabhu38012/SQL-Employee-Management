-- Demonstrate the employee lifecycle using a temporary sample record.
BEGIN TRANSACTION;

INSERT INTO employees (employee_id, employee_name, job_title, annual_salary, department_id)
VALUES (999, 'Riya Das', 'Junior Analyst', 60000, 4);

SELECT 'After insert' AS stage, employee_id, job_title, annual_salary
FROM employees
WHERE employee_id = 999;

UPDATE employees
SET job_title = 'Financial Analyst', annual_salary = 65000
WHERE employee_id = 999;

SELECT 'After update' AS stage, employee_id, job_title, annual_salary
FROM employees
WHERE employee_id = 999;

DELETE FROM employees
WHERE employee_id = 999;

SELECT 'After delete' AS stage, COUNT(*) AS matching_rows
FROM employees
WHERE employee_id = 999;

-- Keep the starting dataset intact for repeat demonstrations.
ROLLBACK;
