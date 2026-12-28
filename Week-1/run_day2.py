import sqlite3
import pandas as pd

# Connect to an in-memory database
conn = sqlite3.connect(":memory:")

# Read and execute the SQL file
with open("Week-1/queries_day2.sql", "r") as file:
    sql_script = file.read()

conn.executescript(sql_script)

# Display the results
queries = {
    "INNER JOIN": """
        SELECT c.customer_name, o.order_id, o.amount
        FROM customers c
        INNER JOIN orders o
        ON c.customer_id = o.customer_id
    """,
    "LEFT JOIN": """
        SELECT c.customer_name, o.order_id, o.amount
        FROM customers c
        LEFT JOIN orders o
        ON c.customer_id = o.customer_id
    """,
    "RIGHT JOIN": """
        SELECT c.customer_name, o.order_id, o.amount
        FROM customers c
        RIGHT JOIN orders o
        ON c.customer_id = o.customer_id
    """,
    "FULL OUTER JOIN": """
        SELECT c.customer_name, o.order_id, o.amount
        FROM customers c
        FULL OUTER JOIN orders o
        ON c.customer_id = o.customer_id
    """
}

for name, query in queries.items():
    print("\n", name)
    print(pd.read_sql_query(query, conn))



# SELF JOIN
query = """
SELECT
    A.customer_name AS Customer_One,
    B.customer_name AS Customer_Two,
    A.city
FROM customers AS A
JOIN customers AS B
ON A.city = B.city
AND A.customer_id < B.customer_id;
"""

print("\nSELF JOIN")
print(pd.read_sql_query(query, conn))
# Identify customers with multiple orders
query = """
SELECT
    c.customer_id,
    c.customer_name,
    COUNT(o.order_id) AS total_orders
FROM customers AS c
LEFT JOIN orders AS o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(o.order_id) > 1;
"""

print("\nCUSTOMERS WITH MULTIPLE ORDERS")
print(pd.read_sql_query(query, conn))
query = """
SELECT
    c.customer_id,
    c.customer_name,
    COUNT(o.order_id) AS total_orders,
    COALESCE(SUM(o.amount), 0) AS total_amount
FROM customers AS c
LEFT JOIN orders AS o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name;
"""

print("\nCUSTOMER-WISE SUMMARY")
print(pd.read_sql_query(query, conn))
conn.close()
