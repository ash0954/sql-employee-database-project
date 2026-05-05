CREATE TABLE employees (
emp_id INT PRIMARY KEY,
name VARCHAR(50),
department VARCHAR(50),
salary DECIMAL(10),
city VARCHAR(50)
);

INSERT INTO employees VALUES
(1, 'Amit', 'IT', 50000, 'Bangalore'),
(2, 'Riya', 'HR', 55000, 'Mumbai'),
(3, 'John', 'IT', 60000, 'Delhi'),
(4, 'Sara', 'Finance', 65000, 'Mumbai'),
(5, 'David', 'IT', 70000, 'Bangalore');

CREATE TABLE departments (
    dept_name VARCHAR(50),
    manager VARCHAR(50)
);

INSERT INTO departments VALUES
('IT', 'Raj'),
('HR', 'Neha'),
('Finance', 'Arjun');

SELECT * FROM employees;

SELECT * FROM departments;

SELECT * FROM employees 
WHERE city = 'Bangalore';

SELECT * FROM employees
WHERE salary > 55000;

SELECT department, COUNT(*) AS total_employees
FROM employees
GROUP BY department;

SELECT * FROM employees
ORDER BY name DESC;

SELECT name, manager
FROM employees e
INNER JOIN departments d
ON e.department = d.dept_name;
