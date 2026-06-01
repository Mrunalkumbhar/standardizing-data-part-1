-- standardizing  data

SELECT trim(company),company
FROM layoffs_staging2;

update layoffs_staging2 set company = trim(company);

select distinct industry from layoffs_staging2
order by 1;

select * from layoffs_staging2
where industry like 'crypto%';

update layoffs_staging2
set industry='Crypto'
where industry like 'crypto%';


select distinct (location) from layoffs_staging2
order by 1;

select distinct country from layoffs_staging2
order by 1;


update layoffs_staging2
set country = 'United States'
where country like 'United States%';

select `date` ,
str_to_date(`date`,'%m/%d/%Y')
from layoffs_staging2;

update layoffs_staging2
set `date`=str_to_date(`date`,'%m/%d/%Y');
select * from layoffs_staging2;

alter table layoffs_staging2
modify column `date` date;