-- Case Statements

select first_name, 
last_name,
age,
CASE
	when age<=30 then 'Young'
    when age between 31 and 50 then 'Old'
    when age >= 50 then 'On deaths doors'
END	as Age_bracket
from employee_demographics;

select first_name, salary,
CASE
	when salary < 50000 then salary + (salary*0.05)
    when salary >= 50000 then salary + (salary*0.07)
END as New_Salary,
CASE
	when dept_id = 6 then salary*0.1
END as Bonus
from employee_salary;

