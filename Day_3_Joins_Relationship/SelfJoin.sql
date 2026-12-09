create table employees (employee_id SERIAL primary key, name varchar(50), manager_id int references employees(employee_id));

insert into employees (name, manager_id) values ('Rahul', null),
('Aman', 1),('Priya', 1),('Neha', 2),('Karan', 2);

select * from employees;

-- Find employees and their managers:
select e.name as employee_name, m.name as manager_name
from employees e join employees m
on m.employee_id = e.manager_id;