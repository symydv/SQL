-- Group by
-- GROUP BY is used to group rows that have the same values in one or more columns, usually so we can perform aggregate operations such as COUNT(), SUM(), AVG(), MIN(), and MAX() on each group.

SELECT gender
FROM employee_demographics
GROUP BY gender;

SELECT gender, AVG(age), MAX(age), MIN(age), COUNT(*)
FROM employee_demographics
GROUP BY gender;

SELECT occupation, salary
FROM employee_salary
GROUP BY occupation, salary;

-- ORDER BY -- ORDER BY is an SQL clause used to sort the rows in the result set based on one or more columns, either in ascending or descending order.
-- by default ASC(ascending order)

SELECT *
FROM employee_demographics
ORDER BY first_name DESC;

SELECT *
FROM employee_demographics
ORDER BY gender, age;