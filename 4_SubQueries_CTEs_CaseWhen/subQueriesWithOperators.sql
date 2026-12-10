create table employee (employee_id SERIAL PRIMARY KEY, name varchar(50), department varchar(50), salary decimal(10,2));
insert into employee (employee_id,name,department, salary) values
	(1, 'Rahul', 'IT', 50000),
    (2, 'Aman', 'HR', 40000),
    (3, 'Priya', 'IT', 70000),
    (4, 'Neha', 'HR', 45000),
    (5, 'Karan', 'IT', 60000);

select * from employee;

-- SQL operators used with subqueries
-- IN	Matches any value in a list
-- Find all employees who belong to either the IT or HR department
select * from employee where department in ('IT','HR');

-- NOT IN	Excludes matching values
-- Find employees who do not belong to the IT department
select * from employee where department not in(select department from employee where department = 'IT');

-- EXISTS	Checks whether rows exist
-- Find employees whose department has at least one employee earning more than ₹60,000.
SELECT * FROM employee e
WHERE EXISTS (
    SELECT 1 FROM employee e2 WHERE e2.department = e.department
	AND e2.salary > 60000);
	
-- NOT EXISTS	Checks whether rows do not exist
-- find employees for whom no other employee in the same department earns more than ₹60,000.
SELECT * FROM employee e
WHERE NOT EXISTS (
    SELECT 1 FROM employee e2 WHERE e2.department = e.department
    AND e2.salary > 60000 AND e2.employee_id <> e.employee_id);
	
-- ANY	Compares with at least one value
-- Find employees whose salary is greater than at least one employee working in the HR department.
Select * from employee where salary > any (select salary from employee where department='HR');

-- ALL	Compares with every value
-- Find employees whose salary is greater than every employee working in the HR department.
select * from employee where salary > all (select salary from employee where department='HR');

