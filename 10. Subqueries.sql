-- Subqueries
# A subquery is a query written inside another SQL query. Inner query runs first.

Select *
from employee_demographics
WHERE employee_id IN 
					(select employee_id
                    from employee_salary
                    where dept_id = 1)
;

Select first_name, salary, 
(select AVG(salary)
from employee_salary)
from employee_salary;


#below sql for avg of max(age) of both the genders.
select  avg(max_age) 
from (
	select gender,  max(age) as max_age
    from employee_demographics
    group by gender ) AS Agg_table
;


