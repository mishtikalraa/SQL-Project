-- Exploratory Data Analysis

		Select * from layoffs_staging2 
		where percentage_laid_off = 1
		order by total_laid_off desc;

		Select company,SUM(total_laid_off) 
		from layoffs_staging2
		group by company
		order by 2 desc;

		Select industry,SUM(total_laid_off) 
		from layoffs_staging2
		group by industry
		order by 2 desc;
        
		Select country,SUM(total_laid_off) 
		from layoffs_staging2
		group by country
		order by 2 desc;
        
        Select MIN(`date`),MAX(`date`)
        from layoffs_staging2;
        
        Select year(`date`),SUM(total_laid_off) 
		from layoffs_staging2
		group by year(`date`)
		order by 1 desc;
        
        Select stage,SUM(total_laid_off) 
		from layoffs_staging2
		group by stage
		order by 2 desc;
        
        Select substr(`date`,1,7) as `Month`,SUM(total_laid_off) 
        from layoffs_staging2
        where  substr(`date`,1,7) is not null
        group by `Month`
        order by 1 asc;
        
        With Rolling_total as 
        (
			Select substr(`date`,1,7) as `Month`,SUM(total_laid_off) as total_off
			from layoffs_staging2
			where  substr(`date`,1,7) is not null
			group by `Month`
			order by 1 asc
        )
        
        Select `Month`,total_off, sum(total_off) over(order by `Month`) as rolling_total
        from Rolling_total;
        
        Select company,Year(`Date`),SUM(total_laid_off)
		from layoffs_staging2
		group by company,Year(`Date`)
		order by 3 desc;
        
        With Company_years(Company,Years,total_laid_off) as
        (
			Select company,Year(`Date`),SUM(total_laid_off)
			from layoffs_staging2
			group by company,Year(`Date`)
        ) ,company_year_rank as
        (
        Select* ,dense_rank() over(partition by Years order by total_laid_off desc) as Ranking
        from Company_years
        where years is not null
        )
        Select * from company_year_rank
        where Ranking <=5;