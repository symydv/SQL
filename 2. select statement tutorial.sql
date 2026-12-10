SELECT * 
FROM parks_and_recreation.employee_demographics;

SELECT first_name, last_name, birth_date, age, age+10
FROM parks_and_recreation.employee_demographics;

# DISTINCT returns all the unique values of a column, in case of multiple columns it returns unique combinations of those columns

SELECT distinct gender
FROM parks_and_recreation.employee_demographics;
SELECT distinct first_name, gender
FROM parks_and_recreation.employee_demographics;