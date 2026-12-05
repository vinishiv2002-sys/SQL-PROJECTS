USE company_db ;

---- Q1. Write a SQL query to display EmployeeID, FirstName, LastName,
---- and DepartmentName for employees who belong to a department.
SELECT employees.EmployeeID, employees.FirstName,
       employees.LastName, departments.DepartmentName
FROM employees
INNER JOIN departments
ON employees.DepartmentID = departments.DepartmentID ;

--- Q2. Write a SQL query to display EmployeeID, FirstName, and Salary
--- for employees who have a salary record.
SELECT employees.EmployeeID, employees.FirstName, salaries.salary
FROM employees
INNER JOIN salaries
ON employees.EmployeeID = salaries.EmployeeID ;

---- Q3. Write a SQL query to display EmployeeID, FirstName,
---- and DepartmentName for all employees, even if they do not belong to any department.
SELECT e.EmployeeID, e.FirstName, d.DepartmentName
FROM employees e
LEFT JOIN departments d
ON e.DepartmentID = d.DepartmentID ;

--- Q4. Write a SQL query to display all departments along with employees
--- working in them. Departments without employees should also appear.
SELECT e.EmployeeID, e.FirstName, d.DepartmentName
FROM departments d
RIGHT JOIN employees e
ON d.DepartmentID = e.DepartmentID ;

--- Q5. Write a SQL query to display EmployeeID, FirstName,
--- DepartmentName, and Salary for employees who have both
--- department and salary information.
CREATE VIEW v1 AS (
SELECT e.EmployeeID, e.FirstName, d.DepartmentName, s.Salary
FROM employees e
INNER JOIN departments d
ON e.DepartmentID = d.DepartmentID
INNER JOIN salaries s
ON e.EmployeeID = s.EmployeeID ) ;

--- Q6. Write a SQL query to display all employees and their salary.
--- Employees without salary should also appear.
SELECT e.EmployeeID, s.Salary
FROM employees e
LEFT JOIN salaries s
ON e.EmployeeID = s.EmployeeID ;

--- Q7. Write a SQL query to display employees who do not have a salary record.
SELECT e.EmployeeID, s.Salary
FROM employees e
LEFT JOIN salaries s
ON e.EmployeeID = s.EmployeeID 
WHERE s.Salary IS NULL ;