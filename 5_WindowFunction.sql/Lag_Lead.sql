
-- LEAD() and LAG():These functions help compare the current row with another row.
-- LAG():retrieves a value from a previous row.
select name, salary, lag(salary) over (order by salary) as prev_salary
from employee;

-- LEAD() retrieves a value from a future row.
select name, salary, lead(salary) over (order by salary) as next_salary
from employee;

-- difference from previous
select name, salary, salary-lag(salary) over (order by salary) as diff_from_prev_salary
from employee;

-- running sum
select employee_id, name, department, salary, sum(salary) over (order by employee_id) as running_total
from employee;

select employee_id, name, department, salary, sum(salary) over (order by employee_id rows between unbounded preceding and current row) as running_total
from employee;