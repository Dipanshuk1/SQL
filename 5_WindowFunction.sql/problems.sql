-- problems
-- Find the second-highest distinct salary.
select * from (select name, salary ,department, dense_rank() over (order by salary desc) as rnk from employee)
as ranked where rnk=2;

-- Ranking Within Departments
select name, department, salary, dense_rank() over (partition by department order by salary desc) as department_rank from employee;

-- Find the top two highest-paid employees in each department.
select * from (select name, department, salary, dense_rank() over (partition by department order by salary desc) 
as department_rank from employee) as rank_table where department_rank in (1,2); 
-- or using CTE
with rank_table as (select name, department, salary, dense_rank() over (partition by department order by salary desc) 
as department_rank from employee)
select name, department, salary, department_rank from rank_table where department_rank in (1,2);

