import sqlite3
import pandas as pd

# Create database
conn = sqlite3.connect(":memory:")

# Read SQL file
with open("queries_day3.sql", "r") as file:
    sql_code = file.read()

# Execute SQL statements
cursor = conn.cursor()

statements = sql_code.split(";")

for statement in statements:

    if statement.strip():

        try:
            cursor.execute(statement)

            if cursor.description:
                result = pd.read_sql_query(statement, conn)

                print("\n" + "=" * 50)
                print("QUERY OUTPUT")
                print("=" * 50)

                print(result.to_string(index=False))

        except sqlite3.Error as error:
            print("Error:", error)

conn.close()

print("\nAll SQL queries executed!")