
import sys
from pathlib import Path

# Add the main project folder to Python's search path
sys.path.append(str(Path(__file__).resolve().parent.parent))

import pandas as pd
from sqlalchemy import text
from db_connection import engine

print("Loading cleaned data into PostgreSQL...")

df = pd.read_csv("data/cleaned_retail_sales.csv")
df["sale_date"] = pd.to_datetime(df["sale_date"]).dt.date

# Let PostgreSQL generate the sale_id values
df = df.drop(columns=["sale_id"], errors="ignore")

try:
    with engine.begin() as connection:
        connection.execute(text("TRUNCATE TABLE sales RESTART IDENTITY"))

    df.to_sql(
        "sales",
        engine,
        if_exists="append",
        index=False,
        method="multi"
    )

    print("SUCCESS: Data loaded into PostgreSQL!")
    print("Records loaded:", len(df))

except Exception as error:
    print("ERROR:", error)
