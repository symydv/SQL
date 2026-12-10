-- Triggers and Events
-- Trigger: Executes automatically when a specific action happens on a table.
-- Event: Executes automatically at a scheduled time or interval.

select *
from employee_demographics;

select *
from employee_salary;

DELIMITER $$
CREATE TRIGGER employee_insert
	AFTER INSERT ON employee_salary  -- means this trigger will execute after insert operation on employee_salary table
    FOR EACH ROW  -- activate trigger for every row updated not just once
BEGIN
	INSERT INTO employee_demographics (employee_id, first_name, last_name)
    VALUES (NEW.employee_id, NEW.first_name, NEW.last_name);
END $$
DELIMITER ;
-- so this above trigger is activated when we insert into employee_salary table and then it update into employee_demographics table according to trigger code.

INSERT INTO employee_salary(employee_id, first_name, last_name, occupation, salary, dept_id)
VALUES(13, 'John', 'Pandey', 'CEO', 1000000, NULL); 
-- after this the data will be added in both employee_salary and employee_demographics due to trigger



-- EVENTS

select *
from employee_demographics;

DELIMITER $$
CREATE EVENT delete_retireess
ON SCHEDULE EVERY 30 SECOND
DO
BEGIN
	DELETE
	from employee_demographics
    where age >= 60;
END $$
DELIMITER ;

SHOW VARIABLES LIKE 'event%'; -- this command is just to see the if event_scheduler is ON or OFF