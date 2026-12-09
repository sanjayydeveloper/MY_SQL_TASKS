CREATE DATABASE STUDENTS;
USE STUDENTS;
CREATE TABLE students_information (
std_name char(20),
mobile_no bigint,
reg_no varchar(20)
);
select * from students_information;
alter table students_information add std_id int;
show tables;
desc students_information;
alter table students_information modify mobile_no int;
alter table students_information rename column reg_no to roll_no;# alter is used to rename column
rename table students_information to std_info;
select * from std_info;
drop table std_info;

insert into students_information values("sanjay",9047865456,"san@30"),("kalai",0000000000,"kalai@22");
insert into students_information values("prithivi",888888,"tom@09");
insert into students_information values(87654,"as@20");
insert into students_information(mobile_no,reg_no) values(87654,"as@20");

insert into students_information values("ajay",987654321,"aj@21"),("ak",54321,"ak@47"),("vj",22,"vj@tr"),("sk",250,"iman@sk");
update students_information set std_name = "sanjay" where reg_no = "as@20";
update students_information set std_name = "vijay",reg_no = "vj@20" where mobile_no = 22;
delete from students_information where std_name = "vijay";
truncate table students_information;
insert into students_information values("ajay",987654321,"aj@21"),("ak",54321,"ak@47"),("vj",22,"vj@tr"),("sk",250,"iman@sk");
update students_information set std_name = "vijay";
