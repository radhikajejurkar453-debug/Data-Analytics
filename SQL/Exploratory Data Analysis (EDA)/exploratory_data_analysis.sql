
-- =====================================================
-- PROJECT: COMPANY LAYOFFS DATA ANALYSIS
-- SECTION: EXPLORATORY DATA ANALYSIS (EDA)
-- DATABASE: world_layoffs
-- TABLE: layoffs_staging3
-- =====================================================

USE world_layoffs;


-- =====================================================
-- 1. VIEW THE DATASET
-- Purpose: Understand the structure and contents
-- =====================================================

SELECT *
FROM layoffs_staging3;


-- =====================================================
-- 2. FIND THE MAXIMUM LAYOFFS
-- Purpose: Find the highest number and percentage
-- of employees laid off in a single record
-- =====================================================

SELECT
    MAX(total_laid_off) AS maximum_layoffs,
    MAX(percentage_laid_off) AS maximum_percentage_laid_off
FROM layoffs_staging3;


-- =====================================================
-- 3. COMPANIES THAT LAID OFF 100% OF THEIR EMPLOYEES
-- Purpose: Identify companies with complete layoffs
-- =====================================================

-- Order by the number of employees laid off

SELECT *
FROM layoffs_staging3
WHERE percentage_laid_off = 1
ORDER BY total_laid_off DESC;


-- Order by funds raised

SELECT *
FROM layoffs_staging3
WHERE percentage_laid_off = 1
ORDER BY funds_raised_millions DESC;


-- =====================================================
-- 4. TOTAL LAYOFFS BY COMPANY
-- Purpose: Find companies with the highest total layoffs
-- =====================================================

SELECT
    company,
    SUM(total_laid_off) AS total_layoffs
FROM layoffs_staging3
GROUP BY company
ORDER BY total_layoffs DESC;


-- =====================================================
-- 5. FIND THE DATE RANGE OF THE DATASET
-- Purpose: Identify the earliest and latest layoff dates
-- =====================================================

SELECT
    MIN(`date`) AS earliest_date,
    MAX(`date`) AS latest_date
FROM layoffs_staging3;


-- =====================================================
-- 6. TOTAL LAYOFFS BY INDUSTRY
-- Purpose: Identify industries most affected by layoffs
-- =====================================================

SELECT
    industry,
    SUM(total_laid_off) AS total_layoffs
FROM layoffs_staging3
GROUP BY industry
ORDER BY total_layoffs DESC;


-- =====================================================
-- 7. TOTAL LAYOFFS BY COUNTRY
-- Purpose: Compare layoffs across different countries
-- =====================================================

SELECT
    country,
    SUM(total_laid_off) AS total_layoffs
FROM layoffs_staging3
GROUP BY country
ORDER BY total_layoffs DESC;


-- =====================================================
-- 8. TOTAL LAYOFFS BY YEAR
-- Purpose: Analyse yearly layoff trends
-- =====================================================

SELECT
    YEAR(`date`) AS layoff_year,
    SUM(total_laid_off) AS total_layoffs
FROM layoffs_staging3
GROUP BY YEAR(`date`)
ORDER BY layoff_year DESC;


-- =====================================================
-- 9. TOTAL LAYOFFS BY COMPANY STAGE
-- Purpose: Compare layoffs across funding stages
-- =====================================================

SELECT
    stage,
    SUM(total_laid_off) AS total_layoffs
FROM layoffs_staging3
GROUP BY stage
ORDER BY total_layoffs DESC;


-- =====================================================
-- 10. MONTHLY LAYOFF ANALYSIS
-- Purpose: Calculate layoffs for each month and year
-- =====================================================

SELECT
    SUBSTRING(`date`, 1, 7) AS layoff_month,
    SUM(total_laid_off) AS total_layoffs
FROM layoffs_staging3
WHERE `date` IS NOT NULL
GROUP BY layoff_month
ORDER BY layoff_month ASC;


-- =====================================================
-- 11. ROLLING TOTAL OF LAYOFFS
-- Purpose: Calculate cumulative layoffs month by month
-- =====================================================

WITH Rolling_Total AS
(
    SELECT
        SUBSTRING(`date`, 1, 7) AS layoff_month,
        SUM(total_laid_off) AS monthly_layoffs
    FROM layoffs_staging3
    WHERE `date` IS NOT NULL
    GROUP BY layoff_month
)

SELECT
    layoff_month,
    monthly_layoffs,
    SUM(monthly_layoffs) OVER (
        ORDER BY layoff_month
    ) AS rolling_total
FROM Rolling_Total
ORDER BY layoff_month ASC;


-- =====================================================
-- 12. TOTAL LAYOFFS BY COMPANY AND YEAR
-- Purpose: Analyse each company's layoffs year by year
-- =====================================================

SELECT
    company,
    YEAR(`date`) AS layoff_year,
    SUM(total_laid_off) AS total_layoffs
FROM layoffs_staging3
WHERE `date` IS NOT NULL
GROUP BY company, YEAR(`date`)
ORDER BY total_layoffs DESC;


-- =====================================================
-- 13. RANK COMPANIES BY LAYOFFS FOR EACH YEAR
-- Purpose: Find the top 5 companies with the highest
-- layoffs in each year
-- =====================================================

WITH Company_Year AS
(
    SELECT
        company,
        YEAR(`date`) AS years,
        SUM(total_laid_off) AS total_laid_off
    FROM layoffs_staging3
    WHERE `date` IS NOT NULL
    GROUP BY company, YEAR(`date`)
),

Company_Year_Rank AS
(
    SELECT
        *,
        DENSE_RANK() OVER (
            PARTITION BY years
            ORDER BY total_laid_off DESC
        ) AS ranking
    FROM Company_Year
)

SELECT *
FROM Company_Year_Rank
WHERE ranking <= 5
ORDER BY years DESC, ranking ASC;
