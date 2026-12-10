-- CTEs (common table expressions)
-- A CTE (Common Table Expression) is a temporary, named result set that we can use within a SQL query.
-- In simple words, CTE allows us to write a query separately, give it a name, and then use that name in another query.
-- It makes complex SQL queries easier to read and understand.

WITH CTE_EXAMPLE AS
(
select gender, avg(salary) avg_sal, max(salary) max_sal, min(salary) min_sal
from employee_demographics dem
join employee_salary sl
	ON dem.employee_id = sl.employee_id 
group by gender
) -- we are saving this whole query's return table as cte_example, we can use this only imidiately after the creation. It is just simplefied alternative for subquery, easy to understand

select AVG(avg_sal) #now we can get avg of avg_sal of male and female.
from CTE_EXAMPLE;


WITH CTE1 AS
(
select employee_id, gender, birth_date
from employee_demographics dem
WHERE birth_date > '1985-01-01'
),
CTE2 AS
(
select employee_id, salary
from employee_salary
where salary > 50000
)

select *
from CTE1
JOIN CTE2
	ON CTE1.employee_id = CTE2.employee_id
;