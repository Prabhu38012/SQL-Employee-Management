BEGIN TRANSACTION;

INSERT INTO departments (department_id, department_name) VALUES
    (1, 'Engineering'),
    (2, 'Sales'),
    (3, 'Human Resources'),
    (4, 'Finance');

INSERT INTO employees (employee_id, employee_name, job_title, annual_salary, department_id) VALUES
    (101, 'Asha Patel', 'Software Engineer', 90000, 1),
    (102, 'Dev Shah', 'Data Analyst', 75000, 1),
    (103, 'Maya Rao', 'Engineering Manager', 110000, 1),
    (104, 'Noah Lee', 'Account Executive', 68000, 2),
    (105, 'Sara Khan', 'Sales Manager', 82000, 2),
    (106, 'Ishan Mehta', 'HR Specialist', 58000, 3);

COMMIT;
