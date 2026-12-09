CREATE DATABASE COMPANYDB;
USE companydb;
CREATE TABLE Employees (
Employee_id INT,
Employee_Name VARCHAR(50),
Age INT,
Department VARCHAR(30),
Salary DECIMAL(10,2)
);

INSERT INTO Employees values(1,"sanjay",23,"IT",30000),(2,"kalai",22,"MCA",350.00),(3,"PRITHIVI",24,"MBA",400.00),(4,"DINESH",25,"BSC",450.00),(5,"SASI",26,"B.COM",200.00);
select * FROM EMPLOYEES;
select current_date();
select now();
select current_timestamp();
select year('2026-11-04') as result from employees;
select month('2026-11-04') as result from employees;
select dayname('2026-11-04') as result from employees;
select dayofweek('2026-11-08') as result from employees;
select dayofyear('2026-11-04') as result from employees;
select dayofmonth('2026-11-04') as result from employees;
select quarter('2026-11-04') as result from employees;
select weekday('2026-11-04') as result from employees;
select date('2026-11-04 13:30:45') as result from employees;
select datediff('2026-12-04','2026-12-10') as result from employees;
select timediff('13:30:45','09:30:45') as result from employees;
select date_add('2026-12-04', interval 25 day ) as result from employees;
select date_sub('2026-12-04', interval 25 day ) as result from employees;
select date_add('2026-12-04', interval 25 day ) as result from employees;
select adddate('2026-12-04', 25) as result from employees;
select subdate('2026-12-04', 25) as result from employees;
select last_day('2026-12-04') as result from employees;
select str_to_date('20-11-2004','%d-%m-%Y') as result;
select makedate(2026,120) as result;
select extract(year from '2004-11-04')as result;
select extract(month from '2004-11-04')as result;
select extract(day from '2004-11-04')as result;






