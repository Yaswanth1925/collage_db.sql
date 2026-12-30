create database company_db;
use company_db;
create table department1(
dept_id INT PRIMARY KEY,
dept_name VARCHAR(50)
);
create table employees(
emp_id INT PRIMARY KEY,
emp_name VARCHAR(50),
salary DECIMAL(10,2),
dept_id INT,
FOREIGN KEY (dept_id) 
REFERENCES department1(dept_id)
);
INSERT INTO department1
VALUES
(10,'IT'),
(20,'MANAGER'),
(30,'HR');

INSERT INTO employees
VALUES
(101,'yashu',20000,10),
(102,'lucky',30000,10),
(103,'siva',40000,20),
(104,'anji',50000,30);
select * from department1;
select *from employees;
SELECT 
e.emp_name,
d.dept_name
FROM employees e
JOIN department1 d
ON e.dept_id = d.dept_id;
