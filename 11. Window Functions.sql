-- Window Functions
# A Window Function performs calculations across a set of related rows without reducing the number of rows returned. 
# In simple words, it allows us to perform calculations like SUM, AVG, COUNT, RANK, etc., while keeping all individual rows in the output.

select dem.first_name, dem.last_name, gender, avg(salary) over(partition by gender) 
from employee_demographics dem
join employee_salary sl
	ON dem.employee_id = sl.employee_id 
;

select first_name, last_name, avg(salary) over()
from employee_salary;


select dem.first_name, dem.last_name, gender, salary, sum(salary) over(partition by gender order by dem.employee_id) as Rolling_total  -- we add over the previous value.
from employee_demographics dem
join employee_salary sl
	ON dem.employee_id = sl.employee_id 
;

select dem.employee_id, dem.first_name, dem.last_name, gender, salary,
ROW_NUMBER() over(partition by gender order by salary desc) as Row_num,
RANK() over(partition by gender order by salary desc) as Rank_num,
DENSE_RANK() over(partition by gender order by salary desc) as Dense_Rank_num #see diff between rank and dense_rank by running the code.
from employee_demographics dem
join employee_salary sl
	ON dem.employee_id = sl.employee_id 
;