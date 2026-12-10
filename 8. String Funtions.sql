-- String Funtions

select length('skyfall');
select first_name, length(first_name), upper(first_name)
from employee_demographics;

-- UPPPER, LOWER and TRIM (L and R)
select upper('sky');
select lower('SKy');
select trim('      sky      ') ;
select rtrim('      sky      ') ; #remove spaces on only right side.
select ltrim('      sky      ') ;

-- LEFT, RIGHT and SUBSTRING
select first_name, left(first_name, 4), right(first_name, 4), substring(first_name, 3,2)
, birth_date, substring(birth_date, 6,2) as birth_month
from employee_demographics;

-- REPLACE
select first_name, replace(first_name, 'a', 'z') # replaces lowercase 'a' with lowercase 'z'
from employee_demographics;

-- LOCATE
select LOCATE('x', 'Alexander');
select first_name, locate('an' ,first_name)
from employee_demographics;

-- CONCAT
select first_name, last_name, concat(first_name, ' ', last_name) as full_name
from employee_demographics;