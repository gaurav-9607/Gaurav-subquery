CREATE DATABASE pw_subquery_db;
USE pw_subquery_db;
CREATE TABLE Employee(
emp_id INT PRIMARY KEY,
name VARCHAR(50),
department_id VARCHAR(10),
salary int
);
CREATE TABLE Department(
department_id VARCHAR(10) PRIMARY KEY,
department_name VARCHAR(10),
location VARCHAR(50)
);
CREATE TABLE Sales(
Sale_id INT PRIMARY KEY,
emp_id INT,
sale_amount INT,
sale_date DATE
);
INSERT INTO Department VALUES
('D01','Sales','Mumbai'),
('D02','Marketing','Delhi'),
('D03','Finance','Pune'),
('D04','HR','Bengluru'),
('D05','IT','Hyderabad');
INSERT INTO Employee VALUES
(101,'Abhishek','D01',62000),
(102,'Shubham','D01',58000),
(103,'Priya','D02',67000),
(104,'Rohit','D03',64000),
(105,'Neha','D03',72000),
(106,'Aman','D03',55000),
(107,'Ravi','D04',60000),
(108,'Sneha','D05',75000),
(109,'Kiran','D05',70000),
(110,'Tanuja','D05',65000);
INSERT INTO Sales VALUES
(201,101,4500,'2025-01-05'),
(202,102,7800,'2025-01-10'),
(203,103,6700,'2025-01-14'),
(204,104,12000,'2025-01-20'),
(205,105,9800,'2025-02-02'),
(206,106,10500,'2025-02-05'),
(207,107,3200,'2025-02-09'),
(208,108,5100,'2025-02-15'),
(209,109,3900,'2025-02-20'),
(210,110,7200,'2025-03-01');
-- Q1:Retrieve the names of employees who earn more 
-- than the average salary of all employees
SELECT name,salary
FROM Employee
WHERE salary > (SELECT AVG(salary)FROM Employee);
-- Q2:Find all Employees who belong to the department
-- with the highest average salary
SELECT e.name,e.salary,e.department_id
from Employee e
WHERE e.department_id = (
SELECT department_id
FROM Employee
GROUP BY department_id
ORDER BY AVG(salary) DESC
LIMIT 1
);
-- Q3:List all employees who have made at least one
-- sale
SELECT name
FROM Employee
WHERE emp_id IN (SELECT DISTINCT emp_id FROM Sales);
SELECT COUNT(*) FROM Sales;
-- Q4:Find the employee with the highest sales
-- amount
SELECT e.name,s.sale_amount
FROM Employee e
JOIN Sales s ON e.emp_id = s.emp_id
WHERE s.sale_amount = (SELECT MAX(sale_amount)
FROM Sales);
-- Q5:Retrieve names of employees whose salaries are 
-- higher than Shubham's salary
SELECT name,salary
FROM Employee
WHERE salary > (SELECT salary FROM Employee
WHERE name = 'Shubham');
-- intermediate level
-- Q1:Find employees who work in the same department 
-- as Abhishek
SELECT name,department_id
FROM Employee
WHERE department_id=(SELECT department_id FROM 
Employee WHERE name = 'Abhishek')
AND name != 'Abhishek';
-- Q2:List departments that have at least one employee
-- earning more than 60000
SELECT department_name
FROM Department
WHERE department_id IN(
SELECT DISTINCT department_id
FROM Employee
WHERE salary > 60000
);
-- Q3:Find the department name of the employee
-- who made the highest sale
SELECT d.department_name
FROM Department d
WHERE d.department_id = (
SELECT e.department_id
FROM Employee e
JOIN Sales s ON e.emp_id = s.emp_id
ORDER BY s.sale_amount DESC
LIMIT 1
);
-- Q4: Retreive employees who have made sales 
-- greater than the average sale amount
SELECT e.name,s.sale_amount
FROM Employee e
JOIN Sales s ON e.emp_id = s.emp_id
WHERE s.sale_amount > (SELECT AVG(sale_amount)FROM 
Sales);
-- Q5:Find the total sales made by employees who earn 
-- more than the average salary
SELECT SUM(s.sale_amount) AS total_sales
FROM Sales s
WHERE s.emp_id IN(
SELECT emp_id FROM Employee
WHERE salary > (SELECT AVG(salary) FROM Employee)
);
-- Advanced level
-- Q1:Find employees who hve not Made any sales
SELECT name
FROM Employee
WHERE emp_id NOT IN ( SELECT DISTINCT emp_id FROM 
Sales WHERE emp_id IS NOT NULL);
-- Q2:List departments where the average salary 
-- is above 55000
SELECT d.department_name,AVG(e.salary) AS avg_salary
FROM Department d
JOIN Employee e ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name
HAVING AVG(e.salary) > 55000;
-- Q3:Retrieve department names where the total
-- sales exceed 10000
SELECT d.department_name,SUM(s.sale_amount) 
AS total_sales
FROM department d
JOIN Employee e ON d.department_id = e.department_id
join Sales s ON e.emp_id = s.emp_id
GROUP BY d.department_id, d.department_name
HAVING SUM(s.sale_amount) > 10000;
-- Q4:Find the employee who made the second highest
-- sale
SELECT e.name,s.sale_amount
FROM Employee e 
JOIN Sales s ON e.emp_id = s.emp_id
WHERE s.sale_amount = (
SELECT MAX(sale_amount)
FROM sales
WHERE sale_amount < (SELECT MAX(sale_amount)FROM Sales)
);
-- Q5:Retreive the names of employees whose
-- salary is greater than the highest sale amount 
-- recorded 
SELECT name,salary
FROM Employee
WHERE salary > (SELECT MAX(sale_amount) FROM Sales);   




