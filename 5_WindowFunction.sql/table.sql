create table employee (employee_id int primary key, name varchar(50), department varchar(50), salary Decimal(10,2));
insert into employee (employee_id, name, department, salary) values
(1,'Rahul', 'IT', 50000),
(2, 'Aman', 'HR', 40000),
(3, 'Priya', 'IT', 70000),
(4, 'Neha', 'HR', 45000),
(5, 'Karan', 'IT', 60000),
(6, 'Riya', 'HR', 55000);

select * from employee;
