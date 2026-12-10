# joins -> JOIN is used to combine rows from two or more tables based on a related column between them.

select *
from employee_demographics;

select *
from employee_salary;


-- INNER JOIN

select *
from employee_demographics AS dem
INNER JOIN employee_salary AS sal   # JOIN by default is INNER JOIN even without writing INNER.
	ON dem.employee_id = sal.employee_id     # here we are using employee_id as matching column. Returns only employees whose employee_id exists in both tables.
;    

select dem.employee_id, age, occupation  # it is nessesary to mention which table's employee_id column we are considering.
from employee_demographics AS dem
INNER JOIN employee_salary AS sal   
	ON dem.employee_id = sal.employee_id  
;  


-- OUTER JOIN
# in outer join there are 2 types LEFT JOIN and RIGHT JOIN
-- 1. LEFT OUTER JOIN (LEFT JOIN)
-- - Returns all rows from the left table.
-- - Returns matching rows from the right table.
-- - If no match exists, right-table columns contain NULL.
-- 2. RIGHT OUTER JOIN (RIGHT JOIN)
-- - Returns all rows from the right table.
-- - Returns matching rows from the left table.
-- - If no match exists, left-table columns contain NULL.

select *
from employee_demographics AS dem
RIGHT JOIN employee_salary AS sal          # as employee_id = 2 does not exist in left table its row values will be null for left table part.
	ON dem.employee_id = sal.employee_id  
;  


-- SELF JOIN

SELECT *
FROM employee_salary emp1
JOIN employee_salary emp2
	ON emp1.employee_id = emp2.employee_id
;

# so why do we need self join, below is an example 
-- It is useful when we want to compare rows within the same table or find relationships between rows in that table.

SELECT emp1.employee_id AS emp_santa, emp1.first_name AS first_name_santa, emp1.last_name AS last_name_santa,
		emp2.employee_id AS emp_name, emp2.first_name AS first_name_emp, emp2.last_name AS last_name_emp
FROM employee_salary emp1
JOIN employee_salary emp2
	ON emp1.employee_id +1 = emp2.employee_id  # adding +1 makes id1 of table1 to pair with id2 of table2 and so on
;


-- Joining multiple tables

select *
from employee_demographics AS dem
INNER JOIN employee_salary AS sal   
	ON dem.employee_id = sal.employee_id  
INNER JOIN parks_departments pd
	ON sal.dept_id = pd.department_id
;  

select *
from parks_departments;