import sqlite3
import pandas as pd

# 1. Create an in-memory sales database
conn = sqlite3.connect(':memory:')
cursor = conn.cursor()

# 2. Create the sales table
cursor.execute('''
CREATE TABLE sales (
    id INTEGER PRIMARY KEY,
    product TEXT,
    region TEXT,
    amount DECIMAL(10,2),
    sale_date DATE,
    quantity INTEGER,
    discount DECIMAL(4,2)
)
''')

# 3. Insert sample sales records
cursor.executemany("INSERT INTO sales VALUES (?,?,?,?,?,?,?)", [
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
    (12, 'Laptop', 'South', 85000, '2026-05-10', 2, None)
])

conn.commit()

# 4. SQL Query 1: Display all sales records
result1 = pd.read_sql("SELECT * FROM sales", conn)
print("Query 1: All Sales Records")
print(result1)

# 5. SQL Query 2: Select specific columns
result2 = pd.read_sql("SELECT product, amount FROM sales", conn)
print("\nQuery 2: Product and Amount")
print(result2)

# 6. SQL Query 3: Filter sales from North region
result3 = pd.read_sql("SELECT * FROM sales WHERE region = 'North'", conn)
print("\nQuery 3: North Region Sales")
print(result3)

# 7. SQL Query 4: Use AND operator
result4 = pd.read_sql(
    "SELECT * FROM sales WHERE region = 'North' AND amount > 40000", conn
)
print("\nQuery 4: North Region Sales Above 40000")
print(result4)

# 8. SQL Query 5: Use OR operator
result5 = pd.read_sql(
    "SELECT * FROM sales WHERE region = 'North' OR region = 'South'", conn
)
print("\nQuery 5: North or South Sales")
print(result5)

# 9. SQL Query 6: Use NOT operator
result6 = pd.read_sql(
    "SELECT * FROM sales WHERE NOT product = 'Laptop'", conn
)
print("\nQuery 6: Sales Excluding Laptops")
print(result6)

# 10. SQL Query 7: Use LIKE operator
result7 = pd.read_sql(
    "SELECT * FROM sales WHERE product LIKE 'P%'", conn
)
print("\nQuery 7: Products Starting with P")
print(result7)

# 11. SQL Query 8: Use IN operator
result8 = pd.read_sql(
    "SELECT * FROM sales WHERE region IN ('North', 'East')", conn
)
print("\nQuery 8: North and East Sales")
print(result8)

# 12. SQL Query 9: Use BETWEEN operator
result9 = pd.read_sql(
    "SELECT * FROM sales WHERE amount BETWEEN 30000 AND 50000", conn
)
print("\nQuery 9: Sales Between 30000 and 50000")
print(result9)

# 13. SQL Query 10: Use IS NULL operator
result10 = pd.read_sql(
    "SELECT * FROM sales WHERE discount IS NULL", conn
)
print("\nQuery 10: Sales with Missing Discount")
print(result10)

# 14. Export one query result to CSV
result3.to_csv('Week-1/north_sales.csv', index=False)
print("\nNorth sales exported successfully!")

# 15. Close database connection
conn.close()