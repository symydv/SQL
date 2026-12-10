-- Data Cleaning
# downloaded the layoff.csv from 'https://github.com/AlexTheAnalyst/MySQL-YouTube-Series/blob/main/layoffs.csv' 
# created a new schema named 'workd_layoffs' by clicking 4th icon from left.
# imported the csv by right clicking on table which open a dropdown where we clicked 'Table data import wizard' and select the downloaded location of csv.

select *
from layoffs;

-- 1. Remove Duplicates
-- 2. Standardize the data	
-- 3. Null values or blank values
-- 4. Remove any column or row which is unneccesary


-- firt we copy our original table for safety purpose. We will only change on the copied table leaving our raw data safe.
CREATE TABLE layoffs_staging
LIKE layoffs;

-- now copy all the data
INSERT layoffs_staging
select *
from layoffs;

select *
from layoffs_staging;
-- ------------------------------------------------------------------------------------------------------------------------------------------------------------------------
# 1. To remove duplicate we can add row number partition by all the columns so every unique column will have row number 1 and duplicates will get row number > 2
-- so lets create a CTE for this 

WITH duplicate_cte AS
(
SELECT *,
ROW_NUMBER() OVER(partition by company, location, industry, total_laid_off, percentage_laid_off, `date`, stage, country, funds_raised_millions) as row_num 
from layoffs_staging
)

select *
from duplicate_cte
where row_num > 1; -- this will give duplicates 

-- select *
-- from layoffs_staging
-- where company = 'Casper';  -- one of the company found duplicate.

-- Now we want to delete the duplicates but we can not just delete it from CTE, we have to delete from actual table
-- For that we create a table with column row_num.
-- To create, right click on layoffs_staging, click copy to clipboard, then click create statement and then paste it below.
-- now add new column row_num in create statement.

CREATE TABLE `layoffs_staging2` (
  `company` text,
  `location` text,
  `industry` text,
  `total_laid_off` int DEFAULT NULL,
  `percentage_laid_off` text,
  `date` text,
  `stage` text,
  `country` text,
  `funds_raised_millions` int DEFAULT NULL,
  `row_num` INT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

select *
from layoffs_staging2;

-- insert all the info with the row_num column into our new table.
INSERT INTO layoffs_staging2
SELECT *,
ROW_NUMBER() OVER(partition by company, location, industry, total_laid_off, percentage_laid_off, `date`, stage, country, funds_raised_millions) as row_num 
from layoffs_staging;

select *
from layoffs_staging2
where row_num > 1;

-- now we can delete the duplicates.

DELETE
from layoffs_staging2
where row_num > 1;

select *
from layoffs_staging2
where row_num > 1;

-- now after deleting the duplicates we dont need the row_num column so we should delete it as it is a redundancy, but for now leave it.
-- ------------------------------------------------------------------------------------------------------------------------------------------------------------------------

# 2. Standardizing Data.
-- Data standardization means converting data into a consistent format or scale so that it becomes easier to compare, analyze and process.

SELECT company, trim(company) -- we see some difference
from layoffs_staging2;

-- so trim the extra spaces from company names
UPDATE layoffs_staging2
SET company = trim(company);

SELECT distinct industry
from layoffs_staging2
order by 1; 
-- with above code we can see that there are some industries that are same but written differently like crypto, crypto currency, cryptocurrency.

SELECT *
from layoffs_staging2
where industry LIKE 'Crypto%'; 

-- now update to standardize the name to just Crypto
UPDATE layoffs_staging2
SET industry = 'Crypto'
WHERE industry LIKE 'Crypto%';

SELECT distinct country
from layoffs_staging2
order by 1; 
-- by running we found the united states is written in two different ways where once it has a full stop after so we sill standardize it
-- simillarly we should check for all the columns to look for inconsistancy in data.

Update layoffs_staging2
set country = TRIM(trailing '.' from country)
where country like 'United States%';

# We can check from table details that the  date column is text datatype we should save it as date datatype.
-- it is 2 step process
-- 1. Update the formate of date column to date formate which is yyyy/mm/dd.
-- 2. Alter the table to change the data type to DATE.

select `date`,  -- using backticks bicause date is an actual keyword in sql so to show column name we inclose it in backticks
str_to_date(`date`, '%m/%d/%Y') -- this gives use yyyy/mm/dd formate of date, remember it is case sensitive. The '%m/%d/%Y' refers to how our data is initially represented in str formate. Capital Y means 4 digit year formate is given.
from layoffs_staging2;

UPDATE layoffs_staging2
SET `date` = str_to_date(`date`, '%m/%d/%Y');
-- after this it is still text but in date formate, so now we can change it in table.

ALTER TABLE layoffs_staging2
MODIFY COLUMN `date` DATE;
 
select *
from layoffs_staging2;

-- ------------------------------------------------------------------------------------------------------------------------------------------------------------------------
# 3. We have to deal with null and black values in the table.

select *
from layoffs_staging2
where industry is null or industry = ''; 
-- there are 4 results Airbnb, Bally's Interactive, Carvana, Juul
-- so we can like search for other Airbnb entries in table and see if we find a value to fill in industry column.

select *
from layoffs_staging2
where company = 'Airbnb'; -- we got 1 extra results in which industry is travel.

-- first set blank values to NULL
update layoffs_staging2
set industry = null
where industry = '';

select *
from layoffs_staging2 t1
JOIN layoffs_staging2 t2
	ON t1.company = t2.company AND t1.location = t2.location
WHERE t1.industry is null AND t2.industry IS not null;

-- so update
update layoffs_staging2 t1
join layoffs_staging2 t2
	ON t1.company = t2.company AND t1.location = t2.location
set t1.industry = t2.industry
WHERE t1.industry is null AND t2.industry IS not null;

-- Bally's Interactive industry remains null because we do not have any other example of same company.


-- ------------------------------------------------------------------------------------------------------------------------------------------------------------------------
# 4. Remove any column or row.
select *
from layoffs_staging2
where total_laid_off IS NULL; -- Initially there are 739 rows where this column value is null
-- we can get total_laid_off value from percentage_laid_off if we had total employee column
-- But since we dont have that column we can not do anything about that null, same goes for fund_raised_millions column we can not replace null values.

select *
from layoffs_staging2
where total_laid_off IS NULL AND percentage_laid_off IS NULL;

-- deleting data is very interesting we have to be 100 percent sure if it is useless
-- like here we can delete the row which has total_laid_off and percentage_laid_off both NULL beacuse they serve no purpose in a table about layoffs

DELETE 
from layoffs_staging2
where total_laid_off IS NULL AND percentage_laid_off IS NULL;


-- now remove the row_num column
alter table layoffs_staging2
drop column row_num;

select *
from layoffs_staging2;
