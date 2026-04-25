

USE sales_analytics;

-- ============================================================
-- 1. Overall Sales Performance
-- ============================================================

-- Q1. What is the total sales, total profit, and average profit margin?
SELECT 
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND((SUM(profit) / SUM(sales)) * 100, 2) AS profit_margin_pct,
    COUNT(DISTINCT order_id) AS total_orders
FROM sales_data;


-- ============================================================
-- 2. Sales Trend Analysis
-- ============================================================

-- Q2. What is the monthly sales trend over the years?
SELECT 
    EXTRACT(YEAR FROM order_date) AS year,
    EXTRACT(MONTH FROM order_date) AS month,
    ROUND(SUM(sales), 2) AS monthly_sales,
    ROUND(SUM(profit), 2) AS monthly_profit
FROM sales_data
GROUP BY 
    EXTRACT(YEAR FROM order_date), 
    EXTRACT(MONTH FROM order_date)
ORDER BY 
    year, 
    month;


-- ============================================================
-- 3. Product Performance Analysis
-- ============================================================

-- Q3. Top 10 products by total sales
SELECT 
    product_name,
    category,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM sales_data
GROUP BY 
    product_id, 
    product_name, 
    category
ORDER BY 
    total_sales DESC
LIMIT 10;

-- Q4. Most profitable vs least profitable product sub-categories
SELECT 
    sub_category,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND((SUM(profit) / SUM(sales)) * 100, 2) AS profit_margin
FROM sales_data
GROUP BY 
    sub_category
ORDER BY 
    total_profit DESC;


-- ============================================================
-- 4. Customer Segmentation Analysis
-- ============================================================

-- Q5. Sales and profit contribution by customer segment
SELECT 
    segment,
    COUNT(DISTINCT customer_id) AS total_customers,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND((SUM(sales) / (SELECT SUM(sales) FROM sales_data)) * 100, 2) AS pct_of_total_sales
FROM sales_data
GROUP BY 
    segment
ORDER BY 
    total_sales DESC;


-- ============================================================
-- 5. Geographical Analysis
-- ============================================================

-- Q6. Top 5 states by sales
SELECT 
    state,
    region,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM sales_data
GROUP BY 
    state,
    region
ORDER BY 
    total_sales DESC
LIMIT 5;

-- Q7. Regions with negative profit (Loss analysis)
SELECT 
    region,
    category,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM sales_data
GROUP BY 
    region, 
    category
HAVING 
    SUM(profit) < 0
ORDER BY 
    total_profit ASC;


-- ============================================================
-- 6. Discount Impact Analysis
-- ============================================================

-- Q8. Does offering a discount increase sales but decrease profit?
SELECT 
    CASE 
        WHEN discount = 0 THEN 'No Discount'
        WHEN discount > 0 AND discount <= 0.2 THEN 'Low Discount (1-20%)'
        WHEN discount > 0.2 AND discount <= 0.4 THEN 'Medium Discount (21-40%)'
        ELSE 'High Discount (>40%)' 
    END AS discount_tier,
    COUNT(order_id) AS total_orders,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(AVG(profit), 2) AS avg_profit_per_order
FROM sales_data
GROUP BY 
    discount_tier
ORDER BY 
    total_sales DESC;
