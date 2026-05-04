-- SQL Retail Sales Analysis
create database Retail_Sales_Project;

-- Use Database
USE Retail_Sales_Project;

-- Create Table
Drop Table IF EXISTS retail_sales;
create table retail_sales
			(
				transactions_id INT PRIMARY KEY,
                sale_date DATE,
                sale_time TIME,
                customer_id INT,
                gender VARCHAR(15),
                age INT,
                category VARCHAR(15),
                quantiy FLOAT,
                price_per_unit FLOAT,
                cogs FLOAT,
                total_sale FLOAT
			);

-- Show Data
SELECT * FROM retail_sales;

-- Count Data
select count(*) from retail_sales;

-- Check Null values In Every columns
SELECT * FROM retail_sales
WHERE transactions_id IS NULL;

SELECT * FROM retail_sales
WHERE Sale_date IS NULL;

SELECT * FROM retail_sales
WHERE sale_time IS NULL;

SELECT * FROM retail_sales
WHERE customer_id IS NULL;

SELECT * FROM retail_sales
WHERE gender IS NULL;

SELECT * FROM retail_sales
WHERE age IS NULL;

SELECT * FROM retail_sales
WHERE category IS NULL;

SELECT * FROM retail_sales
WHERE quantiy IS NULL;

SELECT * FROM retail_sales
WHERE price_per_unit IS NULL;

SELECT * FROM retail_sales
WHERE cogs IS NULL;

SELECT * FROM retail_sales
WHERE total_sale IS NULL;

-- Count Null values Each column
SELECT 
SUM(CASE WHEN transactions_id IS NULL THEN 1 ELSE 0 END) AS transaction_id_null,
SUM(CASE WHEN sale_date IS NULL THEN 1 ELSE 0 END) AS sale_date_null,
SUM(CASE WHEN sale_time IS NULL THEN 1 ELSE 0 END) AS sale_time_null,
SUM(CASE WHEN customer_id IS NULL THEN 1 ELSE 0 END) AS customer_id_null,
SUM(CASE WHEN gender IS NULL THEN 1 ELSE 0 END) AS gender_null,
SUM(CASE WHEN age IS NULL THEN 1 ELSE 0 END) AS age_null,
SUM(CASE WHEN category IS NULL THEN 1 ELSE 0 END) AS category_null,
SUM(CASE WHEN quantiy IS NULL THEN 1 ELSE 0 END) AS quantity_null,
SUM(CASE WHEN price_per_unit IS NULL THEN 1 ELSE 0 END) AS price_per_unit_null,
SUM(CASE WHEN cogs IS NULL THEN 1 ELSE 0 END) AS cogs_null,
SUM(CASE WHEN total_sale IS NULL THEN 1 ELSE 0 END) AS total_sales_null
FROM retail_sales;

-- Check Row Null
SELECT * FROM retail_sales
	WHERE transactions_id is null 
    OR sale_date is null
    OR sale_time is null
    OR customer_id is null
    OR gender is null
    OR age is null
    OR category is null
    OR quantiy is null
    OR price_per_unit is null
    OR cogs is null
    OR total_sale is null ;

-- Data clening
DELETE FROM retail_sales
	WHERE transactions_id is null 
    OR sale_date is null
    OR sale_time is null
    OR customer_id is null
    OR gender is null
    OR age is null
    OR category is null
    OR quantiy is null
    OR price_per_unit is null
    OR cogs is null
    OR total_sale is null ;
    
-- Data Exploration

-- How many sales We have?
SELECT count(*) as Total_Sale FROM retail_sales;

-- How many unique customers we have?
SELECT count(DISTINCT customer_id) as Total_Sale FROM retail_sales;     

-- unique categries
SELECT DISTINCT category  FROM retail_sales;   

-- Data Analysis & Business Key Problems $ Answers

-- Q1: Writes a SQL query to retrieve all columns for sales made on '2022-11-05' ?
SELECT * FROM retail_sales where Sale_date='2022-11-05';

-- Q2: Write a SQL query to retrieve all transactions where the category is 'Clothing'  and the quantity sold is more than equal 4 in the month of Nov-2022 ?
SELECT * from retail_sales 
WHERE category='Clothing' 
		AND date_format(sale_date,'%Y-%m')='2022-11'
        AND quantiy >=4 ;

-- Q3: Write a SQL query to calculate the total sales (total_Sale) for each category ?
SELECT 
	category,
    sum(total_sale) as Net_Sale,
    count(*) as Total_Orders 
    FROM retail_sales 
    group by 1;

-- Q4: Write a SQL query to find the average age of customers who purchased items from the 'Beauty' Categroy ?
SELECT 
category,
round(avg(age),2) as Avg_Age 
FROM retail_sales 
WHERE category='Beauty' ;

-- Q5: Write a SQL query to find all transactions where the total_sale is greater than 1000 ?
SELECT * 
FROM retail_sales 
WHERE total_sale > 1000;

-- Q6: Write a SQL query to find the total number of transactions (transactions_id) made by each gender in each category ?
SELECT category,gender,count(transactions_id) as Total_transaction 
FROM retail_sales 
GROUP BY category,gender 
ORDER BY category,gender desc;
  
-- Q7: Write a SQL query to calculate the average sale for each month. Find out the best selling month in each year ?
SELECT  
Sal_years,
Sal_months,
Avg_Sales
FROM
(
	SELECT 
		year(sale_date) as Sal_years,
		month(sale_date) as Sal_months,
		avg(total_sale) as Avg_Sales,
		Rank() OVER(PARTITION BY year(sale_date)  ORDER BY  avg(total_sale) DESC) AS Ranks
	FROM retail_sales 
	GROUP BY Sal_years,Sal_months 
) AS t1 
WHERE ranks=1;
-- ORDER BY 1, 3 DESC ;

-- Q8: Write a SQL query to find the top 5 customers based on the highest Sales ?
SELECT customer_id,sum(total_sale) as Total_Sales 
FROM retail_sales 
GROUP BY 1 
ORDER BY Total_Sales DESC 
LIMIT 5;
 
-- Q9: Write a SQL query to find the number of unique customers who purchased items from each category ?
SELECT category,COUNT(DISTINCT customer_id) AS Unique_customer
FROM retail_sales 
GROUP BY category

-- Q10: Write a SQL query to create each shift and number of orders ( Example Morning <12, Afternoon Between 12 & 17, Evening >17)?
WITH hourly_sale 
AS 
(SELECT *,
	CASE
		WHEN hour(sale_time) < 12 THEN 'Morning'
        WHEN hour(sale_time) BETWEEN 12 AND 17 THEN 'Afternoon'
		ELSE 'Evening'
	END AS Shift
FROM retail_sales
)
SELECT shift,COUNT(*) as Total_Orders
FROM hourly_sale 
GROUP BY shift;

-- End Project
 