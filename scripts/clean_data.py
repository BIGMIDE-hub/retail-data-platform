
import pandas as pd

df = pd.read_csv("data/retail_sales.csv")

print("Original records:", len(df))

# Remove duplicates
df = df.drop_duplicates()

# Remove missing values
df = df.dropna()

# Convert date column
df["sale_date"] = pd.to_datetime(df["sale_date"])

# Validate quantity and price
df = df[(df["quantity"] > 0) & (df["unit_price"] > 0)]

# Recalculate sales amount
df["total_amount"] = df["quantity"] * df["unit_price"]

# Save cleaned data
df.to_csv("data/cleaned_retail_sales.csv", index=False)

print("SUCCESS: Data cleaning completed!")
print("Cleaned records:", len(df))
print(df.head())
