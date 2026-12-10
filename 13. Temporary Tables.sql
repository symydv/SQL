-- Temporary Tables

-- A Temporary Table is a table that stores data temporarily during a database session.
-- In simple words, we create a temporary table to store the result of a query and use that stored data later in other queries.
-- Unlike a CTE, a temporary table can generally be reused across multiple SQL statements during its session.


CREATE TEMPORARY TABLE temp_table
(
first_name varchar(50),
last_name varchar(50),
favorite_movie varchar(100)
)

select *
from temp_table; 

INSERT INTO temp_table
VALUES('shyam', 'yadav', 'Lord of the rings');

select *
from employee_salary;

CREATE TEMPORARY TABLE salary_over_50k
select *
from employee_salary
where salary>50000;

select * 
from salary_over_50k; -- this temp tables can be even be used in other windows as long as you dont close the windows they stay in context.