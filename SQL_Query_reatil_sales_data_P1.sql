-- Create a database named retail_sales

CREATE DATABASE retail_sales;

USE retail_sales;

-- Then created a table named sales_data under the retail_sales database

CREATE TABLE sales_data (
	transaction_id INT PRIMARY KEY,
    sale_date DATE,
    sale_time TIME,
    customer_id INT,
    gender VARCHAR(20),
    age INT,
    category VARCHAR (20),
    quantity INT,
    price_per_unit FLOAT,
    cogs FLOAT,
    total_sale FLOAT

);

SELECT COUNT(*)
FROM sales_data;

SELECT * FROM sales_data;

-- Step 1:- DATA CLEANING - Checking for any rows with NULL values

SELECT * FROM sales_data
	WHERE 
		transaction_id IS NULL
        OR
        sale_date IS NULL
        OR
		sale_time IS NULL
        OR
		customer_id IS NULL
        OR
		gender IS NULL
        OR
		age IS NULL
        OR
		category IS NULL
        OR
		quantity IS NULL
        OR
		price_per_unit IS NULL
        OR
		cogs IS NULL
        OR
		total_sale IS NULL;
        
        
        
-- Step 2:- DATA CLEANING - Deleting NULL rows

SET SQL_SAFE_UPDATES = 0;

DELETE FROM sales_data
WHERE 
transaction_id IS NULL
        OR
        sale_date IS NULL
        OR
		sale_time IS NULL
        OR
		customer_id IS NULL
        OR
		gender IS NULL
        OR
		age IS NULL
        OR
		category IS NULL
        OR
		quantity IS NULL
        OR
		price_per_unit IS NULL
        OR
		cogs IS NULL
        OR
		total_sale IS NULL;
        

-- Step 3:- DATA EXPLORATION - How many sales do we have?

SELECT COUNT(transaction_id) as total_count_of_sale
FROM sales_data;


-- Step 4:- DATA EXPLORATION - How many UNIQUE customers do we have?

SELECT COUNT(DISTINCT customer_id) as total_count_of_customer
FROM sales_data;


-- Step 5:- DATA EXPLORATION - How many UNIQUE categories do we have?
  
SELECT COUNT(DISTINCT category) as total_count_of_category
FROM sales_data;
    
-- Step 6:- DATA EXPLORATION - What are the UNIQUE categories name?
   
SELECT DISTINCT category
FROM sales_data;


-- Step 7:- DATA ANALYSIS & BUSINESS KEY PROBLEMS/ANSWERS - Write a SQL query to retrieve all columns for sales made on '2022-11-05:

SELECT * FROM sales_data
WHERE sale_date = '2022-12-16';


-- (1) DATA ANALYSIS & BUSINESS KEY PROBLEMS/ANSWERS - Retrieve all transactions where the category is 'Clothing' and the quantity sold is more than 4 in the month of Nov-2022:

SELECT * FROM sales_data
WHERE sale_date BETWEEN '2022-11-01' AND '2022-11-30'
AND category = 'Clothing'
AND quantity >= 4 ;

-- (2) DATA ANALYSIS & BUSINESS KEY PROBLEMS/ANSWERS - Write a SQL query to calculate the total sales (total_sale) and total orders for each category

SELECT category, SUM(total_sale) as net_sale, COUNT(*) as total_orders
FROM sales_data
GROUP BY category;


-- (3) DATA ANALYSIS & BUSINESS KEY PROBLEMS/ANSWERS - Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.

-- QUERY DESIGN 1
SELECT ROUND(AVG(age),1) as beauty_cat_avg_age
FROM
(SELECT *
 FROM sales_data
 WHERE category = 'Beauty') as beauty_cat;

-- QUERY DESIGN 2
SELECT ROUND(AVG(age),1) as beauty_cat_avg_age
FROM sales_data
WHERE category = 'Beauty';


-- (4) DATA ANALYSIS & BUSINESS KEY PROBLEMS/ANSWERS - Write a SQL query to find all transactions where the total_sale is greater than 1000.:

SELECT *
FROM sales_data
WHERE total_sale > 1000;


-- (5) DATA ANALYSIS & BUSINESS KEY PROBLEMS/ANSWERS - Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category.:

SELECT category, gender, COUNT(*) transaction_id
FROM sales_data
GROUP BY category, gender
ORDER BY category;


-- (6) DATA ANALYSIS & BUSINESS KEY PROBLEMS/ANSWERS - Write a SQL query to calculate the average sale for each month. Find out best selling month in each yea? [REVIEW]

SELECT 
	year, month, avg_monthly_sale
FROM
(SELECT YEAR(sale_date) as year, MONTH(sale_date) as month, ROUND(AVG(total_sale),2) as avg_monthly_sale,
RANK() OVER(PARTITION BY YEAR(sale_date) ORDER BY AVG(total_sale) DESC) as ranking
FROM sales_data
GROUP BY 1, 2) as d1
WHERE ranking = 1;


-- (7) DATA ANALYSIS & BUSINESS KEY PROBLEMS/ANSWERS - Write a SQL query to find the top 5 customers based on the highest total sales? [REVIEW]

-- QUERY DESIGN 1
SELECT customer_id, SUM(total_sale) as per_cust_sale,
DENSE_RANK() OVER(ORDER BY SUM(total_sale) DESC) as ranking
FROM sales_data
GROUP BY customer_id LIMIT 5;

-- QUERY DESIGN 2
SELECT customer_id, SUM(total_sale) as per_cust_sale
FROM sales_data
GROUP BY customer_id
ORDER BY per_cust_sale DESC LIMIT 5;


-- (8) DATA ANALYSIS & BUSINESS KEY PROBLEMS/ANSWERS - Write a SQL query to find the number of unique customers who purchased items from each category.

SELECT category, COUNT(DISTINCT customer_id) as unique_cx
FROM sales_data
GROUP BY 1;


-- (9) DATA ANALYSIS & BUSINESS KEY PROBLEMS/ANSWERS - Write a SQL query to create each shift and number of orders (Example Morning <12, Afternoon Between 12 & 17, Evening >17):

WITH hourly_sale
AS
(
SELECT *,
	CASE
    WHEN HOUR(sale_time) < 12 THEN 'Morning'
    WHEN HOUR(sale_time) BETWEEN 12 AND 17 THEN 'Afternoon'
    ELSE 'Evening'
END as shift
FROM sales_data
)
SELECT shift, COUNT(*) total_orders
FROM hourly_sale
GROUP BY shift;

-- END of Project
