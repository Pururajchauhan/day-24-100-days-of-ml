-- Day 24: Pandas Merging DataFrames
-- 100 Days of Machine Learning - original SQL practice by Pururaj Chauhan.
-- Reference fork: https://github.com/Pururajchauhan/100-days-of-machine-learning
-- (original course material belongs to its original author; these queries are my own)

-- Create a small sample table.
CREATE TABLE employees (
    id INTEGER PRIMARY KEY,
    name TEXT,
    city TEXT,
    department TEXT,
    salary INTEGER
);

-- Insert sample rows.
INSERT INTO employees (id, name, city, department, salary) VALUES
    (1, 'Asha', 'Delhi', 'Data', 72000),
    (2, 'Ravi', 'Mumbai', 'Engineering', 85000),
    (3, 'Meera', 'Delhi', 'Data', 91000),
    (4, 'Kunal', 'Pune', 'Support', 54000),
    (5, 'Isha', 'Mumbai', 'Data', 88000),
    (6, 'Arjun', 'Pune', 'Engineering', 67000);

-- Select all rows, highest salary first.
SELECT id, name, city, department, salary
FROM employees
ORDER BY salary DESC;

-- Filter: employees in the Data department earning above 75000.
SELECT name, city, salary
FROM employees
WHERE department = 'Data' AND salary > 75000;

-- Aggregate: average salary and headcount per city.
SELECT city, COUNT(*) AS employees, AVG(salary) AS avg_salary
FROM employees
GROUP BY city
ORDER BY avg_salary DESC;

-- Aggregate with a condition on the group.
SELECT department, AVG(salary) AS avg_salary
FROM employees
GROUP BY department
HAVING AVG(salary) > 70000;

-- Join example: match employees to a small departments table.
CREATE TABLE departments (
    department TEXT PRIMARY KEY,
    manager TEXT
);

INSERT INTO departments (department, manager) VALUES
    ('Data', 'Priya'),
    ('Engineering', 'Rohan'),
    ('Support', 'Sana');

SELECT e.name, e.department, d.manager, e.salary
FROM employees e
JOIN departments d ON e.department = d.department
ORDER BY e.salary DESC;
