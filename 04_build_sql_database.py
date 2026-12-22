import pandas as pd
import sqlite3
from pathlib import Path

# Project location
BASE = Path(
    r"C:\Users\muluh\OneDrive\Desktop\Ecommerce_Customer_Intelligence"
)

# Input and output files
CSV_FILE = BASE / "02 Cleaned Data" / "02_Cleaned_Data" / "cleaned_sales.csv"
DB_FILE = BASE / "04 Sql Analysis" / "ecommerce_intelligence.db"

print("Starting SQL database creation...")

if not CSV_FILE.exists():
    raise FileNotFoundError(f"Cleaned dataset not found: {CSV_FILE}")

# Load cleaned dataset
df = pd.read_csv(CSV_FILE, low_memory=False)

print(f"Dataset loaded: {len(df):,} rows")

# Create database
DB_FILE.parent.mkdir(parents=True, exist_ok=True)

with sqlite3.connect(DB_FILE) as conn:
    df.to_sql(
        "sales",
        conn,
        if_exists="replace",
        index=False,
        chunksize=10000
    )

    check = pd.read_sql_query(
        "SELECT COUNT(*) AS total_rows FROM sales",
        conn
    )

print("\nDATABASE CREATED SUCCESSFULLY")
print(f"Rows stored: {check.iloc[0]['total_rows']:,}")
print(f"Database: {DB_FILE}")