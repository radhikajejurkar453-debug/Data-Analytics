# Company Layoffs Data Analysis Using SQL

## Project Overview
This project focuses on exploring and analysing company layoffs using SQL. The dataset contains information about companies, industries, countries, dates, funding stages and the number of employees laid off.

The main objective is to explore the dataset, identify layoff patterns and understand how layoffs vary across companies, industries, countries and time periods.

## Tools & Technologies
- MySQL
- MySQL Workbench
- SQL

## Dataset Information
The dataset contains fields such as:
- Company
- Location
- Industry
- Total Laid Off
- Percentage Laid Off
- Date
- Stage
- Country
- Funds Raised (Millions)

## Project Workflow

### 1. Data Exploration
- Viewed the dataset.
- Identified the maximum number and percentage of layoffs.
- Found the earliest and latest dates in the dataset.
- Identified companies that reported 100% layoffs.

### 2. Exploratory Data Analysis
- Analysed total layoffs by company.
- Compared layoffs across industries.
- Analysed layoffs by country.
- Examined yearly and monthly layoff trends.
- Compared layoffs across company funding stages.
- Calculated monthly rolling totals.
- Identified the top five companies with the highest layoffs for each year using window functions.

## SQL Concepts Used
- SELECT and FROM
- WHERE
- GROUP BY
- ORDER BY
- Aggregate Functions: SUM(), MAX(), MIN()
- String Functions: SUBSTRING()
- Date Functions: YEAR()
- Common Table Expressions (CTEs)
- Window Functions: SUM() OVER(), DENSE_RANK()
- PARTITION BY

## Project Structure
- `sql/` – SQL scripts used for data exploration, cleaning and analysis.
- `screenshots/` – Screenshots of SQL queries and their outputs.
- `insights/` – Key observations and findings from the analysis.

## Key Findings
The findings will be added after reviewing the actual SQL query results.

Areas explored include:
- Companies with the highest layoffs.
- Industries most affected by layoffs.
- Countries with the highest total layoffs.
- Yearly and monthly layoff patterns.
- Companies with the highest layoffs in each year.

## Learning Outcomes
Through this project, I practised:
- Exploring a real-world dataset using SQL.
- Using aggregate functions to summarise data.
- Grouping and sorting records.
- Extracting month and year from dates.
- Calculating cumulative totals with window functions.
- Ranking companies using DENSE_RANK().
- Using CTEs to organise complex queries.

## Conclusion
This project helped me strengthen my SQL skills through practical data exploration and analysis. It provided hands-on experience with aggregate functions, date functions, CTEs and window functions.
