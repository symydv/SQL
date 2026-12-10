-- HAVING vs WHERE

SELECT gender, AVG(age)
FROM employee_demographics
-- WHERE AVG(age) > 40 -- this is incorrect syntax because AVG is calculated after grouping, so we need HAVING.
GROUP BY gender
HAVING AVG(age) > 40;

select occupation, AVG(salary)
from employee_salary
where occupation LIKE '%manager%'  #filter by row, only occupations containing manager in them.
group by occupation
HAVING avg(salary) > 60000;  #filter by avg salary