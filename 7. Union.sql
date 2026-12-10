# UNION
-- UNION is used to combine the results of two or more SELECT statements into a single result set. By default, UNION removes duplicate rows.

select age, gender
from employee_demographics
UNION
select first_name, last_name
from employee_salary;
-- the above union will provide age, gender from first table and below that names from second but that is bad data and of no use, below is an example of how can it be used to remove duplicates
-- if you use UNION ALL you will get all the results from both the tables without removing the duplicates.

select first_name, last_name
from employee_demographics
UNION
select first_name, last_name
from employee_salary;

# actual use case.
select first_name, last_name, 'Old Man' as Label
from employee_demographics
where age>40 AND gender='male'
UNION 
select first_name, last_name, 'Old Lady' as Label
from employee_demographics
where age>40 AND gender='female'
UNION 
select first_name, last_name, 'Highly paid' as Label
from employee_salary
where salary>70000
ORDER BY first_name, last_name;