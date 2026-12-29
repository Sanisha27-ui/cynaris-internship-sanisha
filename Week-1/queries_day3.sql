-- ============================================
-- WEEK 1 - DAY 3
-- SQL AGGREGATIONS
-- ============================================

-- 1. CREATE TABLE

DROP TABLE IF EXISTS sales;

CREATE TABLE sales (
    id INTEGER PRIMARY KEY,
    product TEXT,
    region TEXT,
    amount DECIMAL(10,2),
    sale_date DATE,
    quantity INTEGER,
    discount DECIMAL(4,2)
);


-- 2. INSERT DATA

INSERT INTO sales VALUES
(1, 'Laptop', 'North', 85000, '2026-01-15', 2, 0.05),
(2, 'Phone', 'South', 45000, '2026-02-20', 5, 0.10),
(3, 'Tablet', 'East', 32000, '2026-01-28', 3, 0.00),
(4, 'Laptop', 'West', 85000, '2026-03-10', 1, 0.15),
(5, 'Phone', 'North', 45000, '2026-02-05', 4, 0.05),
(6, 'Headphones', 'South', 8000, '2026-03-15', 10, 0.00),
(7, 'Tablet', 'North', 32000, '2026-04-01', 2, 0.08),
(8, 'Laptop', 'East', 85000, '2026-01-20', 3, 0.10),
(9, 'Phone', 'West', 45000, '2026-04-18', 6, 0.00),
(10, 'Headphones', 'East', 8000, '2026-02-28', 8, 0.05),
(11, 'Tablet', 'South', 32000, '2026-03-22', 1, 0.12),
(12, 'Laptop', 'South', 85000, '2026-05-10', 2, NULL);


-- ============================================
-- QUERY 1: COUNT
-- Find total number of sales records.
-- ============================================

SELECT COUNT(*) AS total_sales
FROM sales;


-- ============================================
-- QUERY 2: SUM
-- Calculate total sales revenue.
-- ============================================

SELECT SUM(amount) AS total_revenue
FROM sales;


-- ============================================
-- QUERY 3: AVG
-- Calculate average sales amount.
-- ============================================

SELECT AVG(amount) AS average_sales
FROM sales;


-- ============================================
-- QUERY 4: MAX AND MIN
-- Find highest and lowest sales.
-- ============================================

SELECT
    MAX(amount) AS highest_sale,
    MIN(amount) AS lowest_sale
FROM sales;


-- ============================================
-- QUERY 5: GROUP BY REGION
-- Calculate revenue for each region.
-- ============================================

SELECT
    region,
    COUNT(*) AS total_transactions,
    SUM(amount) AS total_revenue,
    AVG(amount) AS average_sales
FROM sales
GROUP BY region;


-- ============================================
-- QUERY 6: GROUP BY PRODUCT
-- Calculate revenue for each product.
-- ============================================

SELECT
    product,
    COUNT(*) AS transactions,
    SUM(amount) AS total_revenue,
    SUM(quantity) AS total_quantity
FROM sales
GROUP BY product;


-- ============================================
-- QUERY 7: GROUP BY MONTH
-- Calculate monthly revenue.
-- ============================================

SELECT
    strftime('%Y-%m', sale_date) AS sale_month,
    COUNT(*) AS total_transactions,
    SUM(amount) AS monthly_revenue
FROM sales
GROUP BY strftime('%Y-%m', sale_date)
ORDER BY sale_month;


-- ============================================
-- QUERY 8: HAVING
-- Find regions with revenue above 100000.
-- ============================================

SELECT
    region,
    SUM(amount) AS total_revenue
FROM sales
GROUP BY region
HAVING SUM(amount) > 100000
ORDER BY total_revenue DESC;


-- ============================================
-- WINDOW FUNCTION
-- Calculate running total of sales.
-- ============================================

SELECT
    id,
    product,
    sale_date,
    amount,

    SUM(amount) OVER (
        ORDER BY sale_date, id
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND CURRENT ROW
    ) AS running_total

FROM sales
ORDER BY sale_date, id;


-- ============================================