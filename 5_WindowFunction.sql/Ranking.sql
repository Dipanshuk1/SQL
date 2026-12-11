-- PARTITION BY:PARTITION BY divides records into separate groups without combining them.
-- Each employee along with the total salary of their respective department.
select name, department, salary, sum(salary) over (partition by department) as department_total from employee;

-- Ranking Window Functions
-- ROW_NUMBER():Assigns a unique sequential number to every row.
select name,salary, row_number() over (order by salary desc, name) as row_num from employee;

-- RANK():Assigns the same rank to tied values but skips subsequent rank numbers.
select name, salary, rank() over (order by salary desc) as salary_rank from employee;

-- DENSE_RANK():Assigns the same rank to tied values without skipping the next rank.
select name, salary, dense_rank() over (order by salary desc) as salary_rank from employee;

