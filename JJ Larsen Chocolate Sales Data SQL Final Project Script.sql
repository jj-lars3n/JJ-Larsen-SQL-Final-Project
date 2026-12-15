-- verifying data set is working proper
SELECT COUNT(*)
FROM sales;

-- checking for nulls
SELECT
    (SELECT COUNT(*) FROM customers WHERE customer_id IS NULL) AS missing_customers,
    (SELECT COUNT(*) FROM stores WHERE store_id IS NULL) AS missing_stores,
    (SELECT COUNT(*) FROM products WHERE product_id IS NULL) AS missing_products,
    (SELECT COUNT(*) FROM calendar WHERE date IS NULL) AS missing_dates,
    (SELECT COUNT(*) FROM sales WHERE order_id IS NULL) AS missing_orders;

-- checking for duplicates 

SELECT customer_id, COUNT(*)
FROM customers
GROUP BY customer_id
HAVING COUNT(*) > 1;

-- making sure each sale has a corresponding product 
SELECT COUNT(*) AS missing_products
FROM sales s
LEFT JOIN products p
ON s.product_id = p.product_id
WHERE p.product_id IS NULL;

--find out which product is causing the missing values
SELECT s.product_id, COUNT(*) AS missing_count
FROM sales s
LEFT JOIN products p
ON s.product_id = p.product_id
WHERE p.product_id IS NULL
GROUP BY s.product_id
ORDER BY missing_count DESC;

--view unmatched product ids
SELECT *
FROM sales
WHERE product_id IN ('P0000', 'P0201');

-- removed transactions with unmatched product IDs
DELETE FROM sales
WHERE product_id IN ('P0000', 'P0201');

-- verify the data set after removal 
SELECT COUNT(*)
FROM sales;

-- Q1 which products generate the most revenue 

SELECT p.product_name, ROUND(SUM(s.revenue), 2) AS TotalRevenue
FROM sales s
INNER JOIN products p
ON s.product_id = p.product_id
GROUP BY p.product_id, p.product_name
ORDER BY TotalRevenue DESC
LIMIT 10;

-- Q2 which countries generate the most profit
SELECT st.country, ROUND(SUM(s.profit), 2) AS TotalProfit
FROM sales s
INNER JOIN stores st
ON s.store_id = st.store_id
GROUP BY st.country
ORDER BY TotalProfit DESC;

-- Q3 who spends more money loyalty or non loyalty memebers 
SELECT c.loyalty_member, ROUND(AVG(s.revenue), 2) AS AverageSpending
FROM sales s
INNER JOIN customers c
ON s.customer_id = c.customer_id
GROUP BY c.loyalty_member
ORDER BY AverageSpending DESC;

-- Q4 which chocolate categories sell the most units
SELECT p.category, SUM(s.quantity) AS TotalUnitsSold
FROM sales s
INNER JOIN products p
ON s.product_id = p.product_id
GROUP BY p.category
ORDER BY TotalUnitsSold DESC;

-- Q5 (the big one) what products generate above and beyond results

SELECT p.product_name, ROUND(SUM(s.revenue), 2) AS TotalRevenue
FROM sales s
INNER JOIN products p
ON s.product_id = p.product_id
GROUP BY p.product_id, p.product_name
HAVING SUM(s.revenue) > (
SELECT AVG(ProductRevenue)
FROM (SELECT SUM(revenue) AS ProductRevenue
FROM sales 
GROUP BY product_id))
ORDER BY TotalRevenue DESC;

--Q6(bonus question so I can use a left join and where)
-- do chocolate lovers aka loyalty members buy more
-- chocolate on the weekends
SELECT ca.day_of_week, SUM(s.quantity) AS TotalChocolateSold
FROM sales s
LEFT JOIN customers c
ON s.customer_id = c.customer_id
LEFT JOIN calendar ca
ON s.order_date = ca.date
WHERE c.loyalty_member = 1
AND ca.day_of_week IN ('Saturday', 'Sunday')
GROUP BY ca.day_of_week
ORDER BY TotalChocolateSold DESC;

--find out why im not getting any results
SELECT date, day_of_week
FROM calendar
WHERE date BETWEEN '2024-12-01' AND '2024-12-07'
ORDER BY date;

--calendar uses integer instead of text
SELECT ca.day_of_week, SUM(s.quantity) AS TotalChocolateSold
FROM sales s
LEFT JOIN customers c
ON s.customer_id = c.customer_id
LEFT JOIN calendar ca
ON s.order_date = ca.date
WHERE c.loyalty_member = 1
AND ca.day_of_week IN (0,1,2,3,4,5,6)
GROUP BY ca.day_of_week
ORDER BY TotalChocolateSold DESC;

-- export that query to colab for graph

-- export loyalty membership for python

SELECT c.loyalty_member, s.revenue
FROM sales s
INNER JOIN customers c
ON s.customer_id = c.customer_id;

-- Counting the total number of chocolate products for query 5

SELECT COUNT(*) AS TotalProducts
FROM products;
