-- Stored Procedures

CREATE PROCEDURE large_salaries()
select *
from employee_salary
where salary >= 50000;

CALL large_salaries();

-- storing multiple queries 

# we can change the delimiter from ';' to anything 
DELIMITER $$
CREATE procedure large_salaries_3()
BEGIN
	select *
	from employee_salary
	where salary >= 50000;
	select *
	from employee_salary
	where salary >= 10000;
END $$
DELIMITER ;

CALL large_salaries_3();

DELIMITER $$
CREATE procedure large_salaries_4(emp_id INT)
BEGIN
	select salary
	from employee_salary
    where employee_id = emp_id;
    
END $$
DELIMITER ;

call large_salaries_4(1);