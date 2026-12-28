-- WEEK 1 DAY 2: SQL JOINS - COMBINING TABLES

-- 1. Create Customers Table
CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    customer_name TEXT,
    city TEXT
);

-- 2. Create Orders Table
CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER,
    amount DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- 3. Insert Customer Records
INSERT INTO customers VALUES
(1, 'Anu', 'Bangalore'),
(2, 'Priya', 'Chennai'),
(3, 'Rahul', 'Mumbai'),
(4, 'Sneha', 'Hyderabad'),
(5, 'Kiran', 'Delhi');

-- 4. Insert Order Records
INSERT INTO orders VALUES
(101, 1, 5000),
(102, 2, 8000),
(103, 1, 3000),
(104, 4, 6000),
(105, 6, 2000);


-- 5. INNER JOIN
-- Displays only customers who have matching orders.

SELECT
    c.customer_id,
    c.customer_name,
    o.order_id,
    o.amount
FROM customers AS c
INNER JOIN orders AS o
ON c.customer_id = o.customer_id;


-- 6. LEFT JOIN
-- Displays all customers, including those without orders.

SELECT
    c.customer_id,
    c.customer_name,
    o.order_id,
    o.amount
FROM customers AS c
LEFT JOIN orders AS o
ON c.customer_id = o.customer_id;


-- 7. RIGHT JOIN
-- Displays all orders, including those without matching customers.

SELECT
    c.customer_id,
    c.customer_name,
    o.order_id,
    o.amount
FROM customers AS c
RIGHT JOIN orders AS o
ON c.customer_id = o.customer_id;


-- 8. FULL OUTER JOIN
-- Displays all matching and non-matching records from both tables.

SELECT
    c.customer_id,
    c.customer_name,
    o.order_id,
    o.amount
FROM customers AS c
FULL OUTER JOIN orders AS o
ON c.customer_id = o.customer_id;


-- 9. SELF JOIN
-- Finds customers living in the same city.

SELECT
    A.customer_name AS Customer_One,
    B.customer_name AS Customer_Two,
    A.city
FROM customers AS A
JOIN customers AS B
ON A.city = B.city
AND A.customer_id < B.customer_id;


-- 10. Identify duplicate rows caused by JOINs
-- Shows customers having multiple orders.

SELECT
    c.customer_id,
    c.customer_name,
    COUNT(o.order_id) AS total_orders
FROM customers AS c
LEFT JOIN orders AS o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(o.order_id) > 1;


-- 11. Fix duplicate customer rows by summarising orders

SELECT
    c.customer_id,
    c.customer_name,
    COUNT(o.order_id) AS total_orders,
    COALESCE(SUM(o.amount), 0) AS total_amount
FROM customers AS c
LEFT JOIN orders AS o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name;


-- END OF DAY 2 SQL PRACTICAL