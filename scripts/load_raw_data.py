import csv
import mysql.connector

# Path to the untouched raw CSV
csv_path = r"C:\Projects\federal-data-termination-analysis\data\raw\federal_data_terminations_tracker_2026-08-17.csv"

# Read the CSV using Python's CSV parser
with open(csv_path, mode="r", encoding="utf-8-sig", newline="") as file:
    reader = csv.DictReader(file)

    fieldnames = reader.fieldnames
    rows = list(reader)

# Validate source file
print("Rows:", len(rows))
print("Columns:", len(fieldnames))
print("Column names:")
print(fieldnames)

# Connect to MySQL
connection = mysql.connector.connect(
    host="localhost",
    port=3306,
    user="root",
    password="REPLACE_WITH_YOUR_PASSWORD",
    database="federal_data_analysis"
)

cursor = connection.cursor()

# Empty the raw table before loading
cursor.execute("TRUNCATE TABLE federal_data_raw;")

# Build the INSERT statement from the CSV column names
columns = ", ".join(f"`{column}`" for column in fieldnames)
placeholders = ", ".join(["%s"] * len(fieldnames))

insert_sql = f"""
INSERT INTO federal_data_raw ({columns})
VALUES ({placeholders})
"""

# Convert each row into values in the correct column order
data = [
    tuple(row[column] if row[column] != "" else None for column in fieldnames)
    for row in rows
]

# Load all rows
cursor.executemany(insert_sql, data)
connection.commit()

print("Raw data successfully loaded into MySQL.")

# Verify database row count
cursor.execute("SELECT COUNT(*) FROM federal_data_raw;")
total_rows = cursor.fetchone()[0]

print("Rows loaded into MySQL:", total_rows)

cursor.close()
connection.close()