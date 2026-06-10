
-- 1.Remove duplicates

		Create table layoffs_staging like layoffs;

		Insert layoffs_staging 
		select * from layoffs;

		select * from layoffs_staging;

		with duplicate_cte as
		 (
		   select *,row_number()
		   over (partition by company,location,industry,total_laid_off,'date',stage,country,funds_raised_millions )
		   as row_no  from layoffs_staging 
		) 
		select* from duplicate_cte 
		where row_no >1;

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
		   `row_no` int
		) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

		insert into layoffs_staging2
		  select *,row_number()
		   over (partition by company,location,industry,total_laid_off,'date',stage,country,funds_raised_millions )
		   as row_no  from layoffs_staging;
		  
		set sql_safe_updates=0;  
		delete  from layoffs_staging2
		where row_no >1;
		   
		select * from layoffs_staging2   where row_no >1;
		   
-- 2.Standardise data
   
	    update layoffs_staging2 
	    set company=TRIM(company);
	   
	    update layoffs_staging2 
	    set industry='Crypto'
	    where industry like 'Crypto%';
	   
		update layoffs_staging2 
	    set country=TRIM(Trailing '.' from country)
	    where country like 'United States%';
	   
		update layoffs_staging2 
	    set `date`=str_to_date(`date`,'%m/%d/%Y');
	   
		Alter table layoffs_staging2
		modify column `date` date;
        
-- 3.Remove null values
         update layoffs_staging2
         set industry=NULL
         where industry ='';
         
         Select t1.industry,t2.industry
         from layoffs_staging2 t1
         join layoffs_staging2 t2
         on t1.company=t2.company
         where (t1.industry is NULL or t1.industry = '')
         and t2.industry is not null;
         
         update layoffs_staging2 t1
         join layoffs_staging2 t2
         on t1.company=t2.company
         set t1.industry = t2.industry
         where (t1.industry is NULL or t1.industry = '')
         and t2.industry is not null;
         
         Delete from layoffs_staging2
         where total_laid_off is null
         and percentage_laid_off is null;
        
       
-- 4.Remove any column or row
     
         Alter table layoffs_staging2
         drop column row_no;