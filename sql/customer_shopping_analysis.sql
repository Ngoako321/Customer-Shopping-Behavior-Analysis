--- CUSTOMER SHOPPING BEHAVIOUR ANALYSIS 
-- TABLE: customer_shopping

USE customer_shopping_db;

-- 1. DATA OVERVIEW 
-- total number of customer records 
SELECT COUNT(*) AS total_customers
FROM customer_shopping;

-- Preview the dataset 
SELECT *
FROM customer_shopping
LIMIT 10;


--2. Customer Demographics

-- Customers by gender
SELECT gender,
       COUNT(*) AS total_customers
FROM customer_shopping
GROUP BY gender;

-- average customer age
SELECT gender,  
       COUNT(AVG(age), 2) AS average_age

FROM customer_shopping;


-- 3. Purchase Analysis 
-- Average, highet and lowest purchase
SELECT 
    ROUND(AVG(purchase_amount_usd), 2) AS average_purchase,
    MAX(purchase_amount_usd) AS highest_purchase
    MIN(purchase_amount_usd) AS lowest_purchase
FROM customer_shopping;

--4. Product Category Analysis 

-- Total purchases and revenue by category
SELECT category,
       COUNT(*) AS total_purchases 
       SUM(purchase_amount_usd) AS total_revenue,
       ROUND(AVG(purchase_amount_usd), 2) AS average_purchase

FROM customer_shopping 
GROUP BY season 
ORDER BY total_revenue DESC;


-- 6. Locaton Analysis
SELECT location, 
       COUNT(*) AS total_purchases,
       SUM(purchase_amount_usd) AS total_revenue,
       ROUND(AVG(purchase_amount_usd), 2) AS average_purchase
    
FROM customer_shopping
GROUP BY location 
ORDER BY total_revenue DESC
LIMIT 10;


-- 7. SUBSCRIPTION ANALYSIS

SELECT subscription_status,
       COUNT(*) AS total_customers,
       ROUND(AVG(purchase_amount_usd), 2) AS average_purchase,
       SUM(purchase_amount_usd) AS total_reenue

FROM customer_shopping
GROUP BY subscription_status
ORDER BY average_purchase DESC;


-- 8. Payment Method Analysis

SELECT payment_method
       COUNT(*) AS total_transactions,
       ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM customer_shopping),2) AS usage_percentage

FROM customer_shopping
GROUP BY payment_method
ORDER BY total_transactions DESC;

-- 9 Customer Age Segmentation 

SELECT 
    CASE 
        WHEN age BETWEEN 18 AND 30 THEN 'Young Adults'
        WHEN age BETWEEN 31 AND 50 THEN 'Adults'
        WHEN age BETWEEN 51 AND 70 THEN 'Oler Adults'
        ELSE 'Other'
    END AS age_segment,

    COUNT(*) AS total_customers,
    ROUND(AVG(purchase_amount_usd), 2) AS average_purchase,
    SUM(purchase_amount_usd) AS total_revenue

FROM CUSTOMER_SHOPPING
GROUP BY age_segment
ORDER BY total_revenue DESC;

-- 10. TOP 5 Purchases

SELECT customer_id,
       age,
       category,
       purchase_amount_usd
FROM customer_shopping
ORDER BY purchase_amount_usd DESC
LIMIT 5;


-- 11. Category Spending Comparison

WITH customer_analysis AS (
    SELECT customer_id,
           category,
           purchase_amount_usd,

           AVG(purchase_amount_usd) OVER (
            PARTITION BY category
           ) AS category_average
FROM customer_shopping

)

SELECT customer_id,
       category,
       purchase_amount_usd,
       ROUND(category_average, 2) AS category_average,

       CASE 
        WHEN purchase_amount_usd > category_average
            THEN 'Above Average'
        WHEN purchase_amount_usd < category_average
            THEN 'Below Average'
        ELSE 'Average'
    END AS spending_status

FROM customer_analysis;


-- 12 category revenue contribution

SELECT category,
       SUM(purchase_amount_usd) * 100.0 / SUM(SUM(purchase_amount_usd) OVER(), 2) AS revenue_percentage

FROM customer_shopping
GROUP BY category
ORDER BY revenue_percentage DESC;




    
