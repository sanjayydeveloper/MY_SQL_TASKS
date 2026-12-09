create database task_1;
use task_1;
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50) NOT NULL,
    department VARCHAR(30),
    salary DECIMAL(10,2),
    joining_date DATE,
    city VARCHAR(30)
);
INSERT INTO employees
(emp_id, emp_name, department, salary, joining_date, city)
VALUES
(1, 'Sanjay', 'IT', 55000, '2024-01-15', 'Chennai'),
(2, 'kalai', 'HR', 35000, '2022-06-10', 'Vellore'),
(3, 'prithivi', 'IT', 65000, '2023-08-20', 'Bangalore'),
(4, 'sasi', 'Finance', 45000, '2024-03-12', 'Chennai'),
(5, 'dinesh', 'HR', 42000, '2025-02-18', 'Vellore'),
(6, 'goutham', 'Finance', 50000, '2023-11-25', 'Bangalore'),
(7, 'Krishna', 'IT', 75000, '2025-05-14', 'Chennai'),
(8, 'pavi', 'Sales', 38000, '2022-09-30', 'Madurai'),
(9, 'shalini', 'Sales', 48000, '2024-07-22', 'Chennai'),
(10, 'vani', 'Finance', 60000, '2025-01-05', 'Vellore');

select upper(emp_name) as upper_case from employees;
select emp_name,year(joining_date) as result from employees;
select emp_name,year(joining_date) as result from employees where year(joining_date) >='2024.01.01';
select department,sum(salary) as total_salary from employees group by department;
select department,avg(salary) as average_salary from employees group by department having avg(salary) > 40000;
select department,sum(salary) as max_salary from employees group by department having sum(salary);
