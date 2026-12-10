create table employees (employee_id SERIAL PRIMARY KEY, name varchar(50), department varchar(50), salary decimal(10,2));
insert into employees (employee_id,name,department, salary) values
	(1, 'Rahul', 'IT', 50000),
    (2, 'Aman', 'HR', 40000),
    (3, 'Priya', 'IT', 70000),
    (4, 'Neha', 'HR', 45000),
    (5, 'Karan', 'IT', 60000);

select * from employees;

-- subquery
-- Find employees earning more than the company's average salary.
select e.name from employees e
where e.salary>(select avg(salary) from employees);

-- types of subqueries
-- 1.single-row subquery:Returns one row or one value.
-- Find the highest-paid employee.
select * from employees where salary=(select max(salary) from employees);

-- 2. Multiple-row subquery: Returns multiple values. Often used with IN, ANY or ALL.
-- Find employees belonging to departments that have at least one employee earning more than 60,000.
select * from employees where department IN (select department from employees where salary>60000);

-- 3. Multiple-column subquery:Returns multiple columns, often used with row comparisons.
-- Find the highest-paid employee in each department, including ties.
select * from employees where (salary,department) IN (select max(salary),department from employees group by department);

-- 4. Scalar subquery: Returns exactly one value.
-- Displays each employee's salary alongside the company average.
select name, salary, (select avg(salary) from employees) as company_avg from employees;

-- Correlated Subqueries
-- Find employees earning more than their department's average salary.
select * from employees e where salary > (select avg(salary) from employees where e.department=department);