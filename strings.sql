create database comp_db;
use comp_db;
create table employees (employee_id int primary key,employee_name varchar(30) not null,age int check(age >= 18),department varchar(20) default "not assigned",salary int check(salary > 0),city varchar(20),joining_date date);
INSERT INTO Employees(Employee_ID, Employee_Name, Age, Department, Salary, City, Joining_Date)VALUES
(101, 'sanjay', 25, 'IT', 45000, 'Chennai', '2023-01-15'),
(102, 'kalai', 28, 'HR', 35000, 'Bangalore', '2022-05-10'),
(103, 'dinesh', 30, 'IT', 55000, 'Chennai', '2021-03-20'),
(104, 'prithivi', 26, 'Finance', 40000, 'Mumbai', '2023-07-12'),
(105, 'sasi', 32, 'IT', 60000, 'Chennai', '2020-06-18'),
(106, 'lokesh', 29, 'HR', 32000, 'Chennai', '2022-09-25'),
(107, 'pavi', 35, 'Finance', 50000, 'Bangalore', '2019-11-05'),
(108, 'Sandhiya', 24, 'Marketing', 30000, 'Hyderabad', '2023-04-14'),
(109, 'Vanitha', 31, 'IT', 48000, 'Coimbatore', '2021-08-30'),
(110, 'divya', 27, 'Marketing', 38000, 'Chennai', '2022-12-01');

select * from employees;
update employees set salary = 75000 where employee_id = 105;
delete from employees where employee_id = 110;
select * from employees where salary > 30000;
select * from employees where department = "it" and city ="chennai";
select * from employees order by salary desc;
SELECT Department, COUNT(*) AS Total_Employees
FROM Employees
GROUP BY Department;
select min(salary) from employees;
select max(salary) from employees;

select department, avg(salary) AS avgerage_salary from employees 
group by department having avg(salary) > 35000;

select department, min(salary) AS min_salary from employees 
group by department having min(salary) > 25000;

select department, max(salary) AS max_salary from employees 
group by department having max(salary) > 45000;

#strings
select upper(department) as result from employees;#The UPPER() function in SQL converts all lowercase letters in a string or column to uppercase. 
select lower(department) as result from employees;#The LOWER() function in SQL converts all uppercase letters in a string to lowercase,
select length(employee_name) as emp_name from employees;#The LENGTH() function in SQL is a string function used to return the length of a string
select concat("sanjay"," ","senthil") as result;#The CONCAT() function in SQL combines two or more strings or column values into a single string
select substring(employee_name,1,6) as result from employees;#The SUBSTRING() function extracts a specific portion of characters from a text string based on a starting position and length
select left(employee_name,4) as result from employees;#The LEFT() function extracts a specific number of characters from the beginning (left side) of a text string
select right(employee_name,4) as result from employees;#The RIGHT() function extracts a specific number of characters starting from the right end of a string
select rtrim("sanjay" "senthil ") as result;#RTRIM() in SQL removes trailing spaces (or specified characters) from the right end of a string
select ltrim("  sanjay" "senthil") as result;#In SQL, the LTRIM() function removes leading spaces or specified characters from the beginning (left side) of a string
select replace(employee_name,"sanjay","sanjay_s") as result from employees;#The REPLACE() function in SQL searches for all occurrences of a specified substring within a string and replaces them with a new substring.
select reverse(employee_name) as result from employees;#In SQL, the REVERSE() function reverses the order of characters in a string
select repeat(employee_name,2) as result from employees;#The REPEAT() function repeats a string as many times as specified. Syntax REPEAT(string, number) The string to repeat number Required.
select insert(employee_name,2,2,"sql") as result from employees;#In SQL, inserting a string means either adding a text value into a table row or inserting a substring inside an existing string.
select locate("a",employee_name) as result from employees;#To find the position of a substring inside a larger string in SQL
select lpad("2",8,"1") as result;#The LPAD() function left-pads a string with another string, to a certain length. Syntax LPAD(string, length, lpad_string)
select rpad("2",8,"1") as result;#The RPAD() function right-pads a string with another string, to a certain length. Syntax RPAD(string, length, rpad_string)
select format(12345.678,1) as result;#The FORMAT() function formats a value with the specified format. Use the FORMAT() function to format date/time values and number values.


select * from employees order by salary desc limit 3;
