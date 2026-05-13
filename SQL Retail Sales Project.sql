-- SQL Retail Sales Project (MySQL Version)

-- Step 1: Create Database
CREATE DATABASE IF NOT EXISTS sql_project_p1;

-- Step 2: Use Database
USE sql_project_p1;

-- Step 3: Drop Table if Exists
DROP TABLE IF EXISTS retail_sales;

-- Step 4: Create Table
CREATE TABLE retail_sales (
    transactions_id INT PRIMARY KEY,
    sale_date DATE,
    sale_time TIME,
    customer_id INT,
    gender VARCHAR(15),
    age INT,
    category VARCHAR(15),
    quantity INT,
    price_per_unit FLOAT,
    cogs FLOAT,
    total_sale FLOAT
);

-- DATA CHECKING

-- View First 10 Rows
SELECT * 
FROM retail_sales
LIMIT 10;

-- Count Total Records
SELECT COUNT(*) AS total_records
FROM retail_sales;

-- DATA CLEANING

-- Find NULL Values
SELECT *
FROM retail_sales
WHERE transactions_id IS NULL
   OR sale_date IS NULL
   OR sale_time IS NULL
   OR customer_id IS NULL
   OR gender IS NULL
   OR age IS NULL
   OR category IS NULL
   OR quantity IS NULL
   OR price_per_unit IS NULL
   OR cogs IS NULL
   OR total_sale IS NULL;

-- Delete NULL Records
DELETE FROM retail_sales
WHERE transactions_id IS NULL
   OR sale_date IS NULL
   OR sale_time IS NULL
   OR customer_id IS NULL
   OR gender IS NULL
   OR age IS NULL
   OR category IS NULL
   OR quantity IS NULL
   OR price_per_unit IS NULL
   OR cogs IS NULL
   OR total_sale IS NULL;

-- DATA EXPLORATION

-- Total Sales Records
SELECT COUNT(*) AS total_sales
FROM retail_sales;

-- Total Unique Customers
SELECT COUNT(DISTINCT customer_id) AS total_customers
FROM retail_sales;

-- Unique Categories
SELECT DISTINCT category
FROM retail_sales;

-- DATA ANALYSIS AND BUSINESS PROBLEMS

-- Q1. Sales on Specific Date
SELECT *
FROM retail_sales
WHERE sale_date = '2022-11-05';

-- Q2. Clothing Sales in Nov 2022 with Quantity >= 4
SELECT *
FROM retail_sales
WHERE category = 'Clothing'
  AND DATE_FORMAT(sale_date, '%Y-%m') = '2022-11'
  AND quantity >= 4;

-- Q3. Total Sales for Each Category
SELECT 
    category,
    SUM(total_sale) AS net_sale,
    COUNT(*) AS total_orders
FROM retail_sales
GROUP BY category;

-- Q4. Average Age of Beauty Customers
SELECT 
    ROUND(AVG(age), 2) AS avg_age
FROM retail_sales
WHERE category = 'Beauty';

-- Q5. Transactions Where Total Sale > 1000
SELECT *
FROM retail_sales
WHERE total_sale > 1000;

-- Q6. Total Transactions by Gender in Each Category
SELECT
    category,
    gender,
    COUNT(*) AS total_transactions
FROM retail_sales
GROUP BY category, gender
ORDER BY category;

-- Q7. Best Selling Month in Each Year
SELECT year, month, avg_sale
FROM (
    SELECT
        YEAR(sale_date) AS year,
        MONTH(sale_date) AS month,
        AVG(total_sale) AS avg_sale,
        RANK() OVER(
            PARTITION BY YEAR(sale_date)
            ORDER BY AVG(total_sale) DESC
        ) AS ranking
    FROM retail_sales
    GROUP BY YEAR(sale_date), MONTH(sale_date)
) AS t1
WHERE ranking = 1;

-- Q8. Top 5 Customers by Total Sales
SELECT
    customer_id,
    SUM(total_sale) AS total_sales
FROM retail_sales
GROUP BY customer_id
ORDER BY total_sales DESC
LIMIT 5;

-- Q9. Unique Customers per Category
SELECT
    category,
    COUNT(DISTINCT customer_id) AS unique_customers
FROM retail_sales
GROUP BY category;

-- Q10. Orders by Shift
WITH hourly_sale AS (
    SELECT *,
        CASE
            WHEN HOUR(sale_time) < 12 THEN 'Morning'
            WHEN HOUR(sale_time) BETWEEN 12 AND 17 THEN 'Afternoon'
            ELSE 'Evening'
        END AS shift
    FROM retail_sales
)

SELECT
    shift,
    COUNT(*) AS total_orders
FROM hourly_sale
GROUP BY shift;