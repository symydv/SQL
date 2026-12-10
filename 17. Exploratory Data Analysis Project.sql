# Exploratory Data Analysis.
-- Exploratory Data Analysis (EDA) is the process of examining, analyzing and understanding a dataset before applying statistical models or Machine Learning algorithms.
-- In simple words, EDA means exploring your data to understand what it contains, identify patterns, find problems and discover useful insights.

select *
from layoffs_staging2;

select max(total_laid_off), max(percentage_laid_off)
from layoffs_staging2;

select *
from layoffs_staging2
where percentage_laid_off = 1;

-- lets look at total laid off per company and per industry etc.
select company, sum(total_laid_off)
from layoffs_staging2
group by company
order by 2 desc; -- 2 means second column, which is sum(total_laid_off).

select industry, sum(total_laid_off)
from layoffs_staging2
group by industry
order by 2 desc;

select country, sum(total_laid_off)
from layoffs_staging2
group by country
order by 2 desc;

select YEAR(`date`), sum(total_laid_off)
from layoffs_staging2
group by YEAR(`date`)
order by 1 desc;

select substring(`date`, 1,7) as `MONTH`, sum(total_laid_off)
from layoffs_staging2
where substring(`date`, 1,7) is not NULL
group by `MONTH`
order by 1;

with Rolling_total as 
(
select substring(`date`, 1,7) as `MONTH`, sum(total_laid_off) as total_off
from layoffs_staging2
where substring(`date`, 1,7) is not NULL
group by `MONTH`
order by 1
)
select `MONTH`, total_off, SUM(total_off) over(order by `MONTH`)
from Rolling_total;

-- see what is the date range of the data

select MIN(`date`), max(`date`)
from layoffs_staging2;


select company, YEAR(`date`), sum(total_laid_off)
from layoffs_staging2
group by company, YEAR(`date`)
order by 3 desc;

with Company_Year(company, years, total_laid_off)  as
(
select company, YEAR(`date`), sum(total_laid_off)
from layoffs_staging2
group by company, YEAR(`date`)
)
select *, dense_rank() OVER(partition by years order by total_laid_off desc) as Ranking 
from Company_Year
where years is not null;








