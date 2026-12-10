-- Common Table Expressions (CTEs)
-- Find employees earning above average salary
with avg_salary as (select avg(salary) as average from employee)
select * from employee where salary > (select average from avg_salary);

-- Find all employees who earn more than ₹50,000 using a CTE.
with high_salary as (select * from employee where salary > 50000)
select * from high_salary;

-- CTE with GROUP BY
-- Find the average salary of each department using a CTE.
with department_salary as (select department, avg(salary) from employee group by department)
select * from department_salary;

-- Multiple CTEs
-- Find employees earning more than their department's average salary.
with department_avg as (select avg(salary) as avg_salary, department from employee group by department),
high_salary as (select e.name,e.department, e.salary, d.avg_salary from 
employee e join department_avg d on e.department=d.department where e.salary > d.avg_salary)
select * from high_salary;
