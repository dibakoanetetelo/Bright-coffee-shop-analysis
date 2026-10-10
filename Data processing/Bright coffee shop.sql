--check if table is running
SELECT*
FROM bright_coffee.default.sales;

--To select the number of rows i want
SELECT*
FROM bright_coffee.default.sales
LIMIT 100;

--How many stores we have
--To check the name of the stores location that i have
SELECT DISTINCT store_location
FROM bright_coffee.default.sales;

--What is the period of this data?
--When did we start collecting this data,and when last did we collect the last record
SELECT MIN(transaction_date) AS start_dt,
MAX(transaction_date) AS last_dt
FROM bright_coffee.default.sales;

--What are the business hour of the shop?
SELECT MIN(transaction_time)AS opening_time,
MAX(transaction_time)AS Closing_time
FROM bright_coffee.default.sales;

SELECT store_location,
COUNT(DISTINCT product_id) AS number_of_products
FROM bright_coffee.default.sales
GROUP BY store_location;

--What are the different product category we have?
SELECT DISTINCT product_category
FROM bright_coffee.default.sales;

--How many products are we selling per store?
SELECT store_location,COUNT(DISTINCT product_id)
FROM bright_coffee.default.sales
GROUP BY store_location;

--Total revenue
SELECT SUM(transaction_qty * CAST(REPLACE(unit_price, ',', '.') AS DOUBLE)) AS total_revenue
FROM bright_coffee.default.sales;

--BIG CODE
SELECT transaction_date,
DAYNAME(transaction_date) AS Day_name, --DAYNAME gives the name of a specific date. New column
MONTHNAME(transaction_date)AS Month_name, --MONTHNAME gives the name of a specific month. New column
COUNT(transaction_id)AS number_of_sales, --Calculating all the rows. New column
SUM(transaction_qty)AS units_sold, --Calculating total umits sold. New column
COUNT(DISTINCT product_id)AS unique_products, --Counting the number of unique products. New column
COUNT(store_id)AS number_of_stores, --counts all the rows.New column
SUM(transaction_qty * CAST(REPLACE(unit_price, ',', '.') AS DOUBLE)) AS total_revenue,

CASE WHEN DAYNAME(transaction_date) IN ('Sat','Sun') THEN 'Weekend'
WHEN DAYNAME(transaction_date) IN ('Mon','Tue','Wed','Thur','Fri') THEN 'Weekday'
END AS day_classification,

CASE WHEN transaction_time BETWEEN '06:00:00' AND '11:59:59' THEN 'Morning'
WHEN transaction_time BETWEEN '12:00:00' AND '17:59:59' THEN 'Afternoon'
WHEN transaction_time BETWEEN '18:00:00' AND '21:59:59' THEN 'Evening'
END AS time_classification,
store_location,
product_category,
product_type,
product_detail
FROM bright_coffee.default.sales
GROUP BY ALL;
COUNT(DISTINCT product_id)
