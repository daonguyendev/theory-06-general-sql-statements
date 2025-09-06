create database employee_management;

use employee_management;
go

-- DDL: Data Definition Language
create table departments (
	id int not null primary key,
	name nchar(45) not null
);

create table employees (
	id	int not null identity(1,1) primary key,
	name nvarchar(45) not null,
	salary int not null,
	gender char(10) not null,
	age int not null,
	city nchar(45),
	department_id int not null,
	foreign key (department_id) references departments(id)
);

insert into departments(id, name) values
(1, 'IT'),
(2, 'Human Resource'),
(3, 'Finance'),
(4, 'Marketing'),
(5, 'Sales')
;

insert into employees(name, salary, gender, age, city, department_id) values
('Nguyễn Văn Tý', 15000, 'Nam', 22, 'Ho Chi Minh', 1),
('Nguyễn Thị Sửu', 18000, 'Nữ', 25, 'Ho Chi Minh', 2),
('Lê Thị Dần', 20000, 'Nữ', 26, 'Ho Chi Minh', 3),
('Trần Văn Mão', 15000, 'Nam', 18, 'Ho Chi Minh', 4),
('Lê Thị Mỹ', 15000, 'Nữ', 18, 'Ho Chi Minh', 4),
('Trần Văn Tỵ', 15000, 'Nam', 20, 'Ho Chi Minh', 5),
('Đinh Tiến Ngọ', 15000, 'Nữ', 20, 'Ho Chi Minh', 5)
;

select * from departments;

drop table employees;

update departments
set name = 'HR'
where id = 2;

select * from employees where gender = 'Nữ';

alter database employee_management
collate Latin1_General_100_CI_AS_SC_UTF8;