
from sqlalchemy import text
from db_connection import engine

print("Creating sales table...")

create_table_query = """
CREATE TABLE IF NOT EXISTS sales (
    sale_id SERIAL PRIMARY KEY,
    order_id VARCHAR(50),
    product_name VARCHAR(150),
    category VARCHAR(100),
    quantity INTEGER,
    unit_price NUMERIC(10, 2),
    total_amount NUMERIC(12, 2),
    sale_date DATE,
    customer_id VARCHAR(50),
    region VARCHAR(100)
);
"""

try:
    with engine.begin() as connection:
        connection.execute(text(create_table_query))

    print("SUCCESS: Sales table created!")

except Exception as error:
    print("ERROR:", error)
