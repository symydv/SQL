# Limit and Aliasing 

SELECT *
FROM employee_demographics
ORDER BY age DESC
LIMIT 3  #will select top 3 results
;

SELECT *
FROM employee_demographics
ORDER BY age DESC
LIMIT 2, 1  #start at position 2 and select 1 result after that postion
;


-- Aliasing

SELECT gender, AVG(age) as avg_age  -- we can give temporary names(alias) to agregates -- writing 'as' is optional.
FROM employee_demographics
GROUP BY gender
HAVING avg_age > 40;