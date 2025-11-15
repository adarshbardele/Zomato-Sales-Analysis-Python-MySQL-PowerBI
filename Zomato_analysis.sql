-- 1. Create Database
CREATE DATABASE IF NOT EXISTS zomato_analysis;
USE zomato_analysis;

-- =========================================
-- SQL Setup for Zomato Sales Analysis Project
-- Includes: Database creation + Table schema
-- =========================================

-- 1. Create Database
CREATE DATABASE IF NOT EXISTS zomato_analysis;
USE zomato_analysis;

-- 2. Create Table
DROP TABLE IF EXISTS zomato_data;

CREATE TABLE zomato_data (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255),
    online_order VARCHAR(10),
    book_table VARCHAR(10),
    rate DECIMAL(3,1),
    votes INT,
    approx_cost FLOAT,
    listed_in_type VARCHAR(255)
);

-- 1. Total Restaurants
SELECT COUNT(*) AS total_restaurants FROM zomato_data;

-- 2. % Restaurants Accepting Online Orders
SELECT 
    (SUM(CASE WHEN online_order = 'Yes' THEN 1 ELSE 0 END) / COUNT(*)) * 100 AS online_order_percentage
FROM zomato_data;

-- 3. Average Rating
SELECT AVG(rate) AS avg_rating FROM zomato_data;

-- 4. Most Common Restaurant Type
SELECT listed_in_type, COUNT(*) AS total
FROM zomato_data
GROUP BY listed_in_type
ORDER BY total DESC;

commit;
