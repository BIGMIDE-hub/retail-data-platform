
-- 1. View all sales records
SELECT * FROM sales;

-- 2. Total number of sales records
SELECT COUNT(*) AS total_sales
FROM sales;

-- 3. Total revenue
SELECT SUM(total_amount) AS total_revenue
FROM sales;

-- 4. Revenue by product
SELECT
    product_name,
    SUM(total_amount) AS product_revenue
FROM sales
GROUP BY product_name
ORDER BY product_revenue DESC;

-- 5. Revenue by region
SELECT
    region,
    SUM(total_amount) AS regional_revenue
FROM sales
GROUP BY region
ORDER BY regional_revenue DESC;

-- 6. Total quantity sold by product
SELECT
    product_name,
    SUM(quantity) AS total_quantity
FROM sales
GROUP BY product_name
ORDER BY total_quantity DESC;
