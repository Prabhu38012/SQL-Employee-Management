-- 1. Find employees earning at least 75,000 per year, highest salary first.
SELECT employee_name, job_title, annual_salary
FROM employees
WHERE annual_salary >= 75000
ORDER BY annual_salary DESC, employee_id;

-- 2. Combine each employee with their department name.
SELECT e.employee_name, e.job_title, d.department_name
FROM employees AS e
INNER JOIN departments AS d ON e.department_id = d.department_id
ORDER BY d.department_name, e.employee_name, e.employee_id;

-- 3. Report headcount, payroll, and average salary for every department.
SELECT d.department_name,
       COUNT(e.employee_id) AS employee_count,
       COALESCE(SUM(e.annual_salary), 0) AS annual_payroll,
       ROUND(AVG(e.annual_salary), 2) AS average_salary
FROM departments AS d
LEFT JOIN employees AS e ON e.department_id = d.department_id
GROUP BY d.department_id, d.department_name
ORDER BY employee_count DESC, d.department_name;

-- 4. Find departments with at least two employees.
SELECT d.department_name, COUNT(e.employee_id) AS employee_count
FROM departments AS d
INNER JOIN employees AS e ON e.department_id = d.department_id
GROUP BY d.department_id, d.department_name
HAVING COUNT(e.employee_id) >= 2
ORDER BY employee_count DESC, d.department_name;
