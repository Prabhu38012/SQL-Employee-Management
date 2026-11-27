# Employee Management System

A SQLite mini-project for maintaining an employee roster and reporting headcount, annual payroll, and average salaries by department. The sample data contains six fictional employees across four departments. Salary figures are whole currency units.

## Run locally

Open a terminal in this folder and start the [SQLite command-line shell](https://www.sqlite.org/cli.html) with `sqlite3 ":memory:"`. Enter these commands at the `sqlite>` prompt. A new in-memory database lets you rerun the full project each time you open the shell.

```text
.bail on
.headers on
.mode column
.read 01_schema.sql
.read 02_seed.sql
.read 03_reports.sql
.read 04_crud_demo.sql
.quit
```

## SQL concepts and results

| Script | Concepts | What it does |
| --- | --- | --- |
| `01_schema.sql` | `CREATE TABLE`, primary keys, foreign keys | Creates the departments and employees tables. |
| `02_seed.sql` | `INSERT` | Loads four departments and six employees. |
| `03_reports.sql` | `WHERE`, `ORDER BY`, `COUNT`, `SUM`, `AVG`, `GROUP BY`, `HAVING`, `INNER JOIN`, `LEFT JOIN` | Filters salaries, lists employees with their departments, summarizes payroll, and finds departments with two or more employees. |
| `04_crud_demo.sql` | `INSERT`, `SELECT`, `UPDATE`, `DELETE`, `ROLLBACK` | Creates a demo employee at 60,000, updates the salary to 65,000, and checks that zero matching rows remain after deletion. |

The department summary should show these rows. SQLite displays `NULL` values as blanks by default.

| Department | Employees | Annual payroll | Average salary |
| --- | ---: | ---: | ---: |
| Engineering | 3 | 275,000 | 91,666.67 |
| Sales | 2 | 150,000 | 75,000.00 |
| Human Resources | 1 | 58,000 | 58,000.00 |
| Finance | 0 | 0 | NULL |

## Interview walkthrough

1. Explain the one-to-many relationship. Each employee belongs to one department, and each department can have many employees. The foreign key validates the department ID.
2. Open the payroll report. The `LEFT JOIN` keeps Finance in the result even though it has no employees. `COUNT(e.employee_id)` returns zero for Finance because it counts only non-NULL employee IDs.
3. Compare the salary filter and the headcount filter. `WHERE` filters individual employee rows before grouping. `HAVING` filters department groups after counting.
4. Run the CRUD demo and show the inserted row, the salary update, and the zero-row deletion check. The transaction ends with a rollback so the demo is repeatable on the starter data.

## Publish on GitHub and submit

1. Sign in to GitHub and [create a repository](https://github.com/new) named `employee-management-sql` with **Public** visibility. Leave the README, gitignore, and license options unset.
2. On the empty repository page, choose **uploading an existing file**. Upload this README and the four SQL files at the repository root, then commit the upload.
3. Open the repository in a private browser window to check that its files are publicly visible. Copy the repository address, such as `https://github.com/YOUR-USERNAME/employee-management-sql`, into the project URL field in Superset and submit it.

See [GitHub's repository creation guide](https://docs.github.com/en/repositories/creating-and-managing-repositories/creating-a-new-repository) for more detail.
