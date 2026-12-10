 -- WHERE clause
 
SELECT *
FROM parks_and_recreation.employee_salary
WHERE first_name = "Leslie";
 
SELECT *
FROM parks_and_recreation.employee_salary
WHERE salary > 65000;
 
SELECT *
FROM employee_demographics
where gender != 'Female';

SELECT *
FROM employee_demographics
WHERE birth_date > '1983-06-1';

-- AND, OR, NOT -- LOGICAL OPERATORS
 
SELECT *
FROM employee_demographics
WHERE birth_date > '1983-06-1'
OR gender = 'Male';

SELECT *
FROM employee_demographics
WHERE birth_date > '1983-06-1'
OR NOT gender = 'Male';

SELECT *
FROM employee_demographics
WHERE (first_name = 'Leslie' AND age = 44) OR age > 55;

-- LIKE statement
-- %(anything after in any number) and _(specific number of letters after)
SELECT *
FROM employee_demographics
WHERE first_name LIKE 'Jer%';

SELECT *
FROM employee_demographics
WHERE first_name LIKE '%er%';

SELECT *
FROM employee_demographics
WHERE first_name LIKE 'a__';


