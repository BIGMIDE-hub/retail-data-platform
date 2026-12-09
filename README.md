# Retail Data Engineering Project

## Project Overview

This project demonstrates the development of a retail data engineering pipeline using Python, PostgreSQL and SQL.

The project focuses on collecting, cleaning, transforming, storing and analysing retail sales data to generate useful business insights.

## Objectives

- Clean and prepare raw retail sales data.
- Remove duplicate and missing records.
- Validate sales quantities and prices.
- Store cleaned data in a PostgreSQL database.
- Perform SQL queries to analyse sales performance.
- Automate the data cleaning and loading process.

## Technologies Used

- **Python** – Data processing and pipeline automation.
- **Pandas** – Data cleaning and transformation.
- **PostgreSQL** – Relational database management.
- **SQL** – Data querying and analysis.
- **SQLAlchemy** – Database connection and data loading.
- **Git and GitHub** – Version control and project hosting.

## Project Structure

```text
retail-data-platform/
│
├── data/
│   ├── retail_sales.csv
│   └── cleaned_retail_sales.csv
│
├── scripts/
│   ├── clean_data.py
│   └── load_data.py
│
├── sql/
│   └── analysis_queries.sql
│
├── db_connection.py
├── create_tables.py
├── run_pipeline.py
├── requirements.txt
├── .gitignore
└── README.md
```

## Data Pipeline Workflow

The project follows an ETL (Extract, Transform, Load) process:

1. **Extract:** Read raw retail sales data from a CSV file.
2. **Transform:** Remove duplicates, handle missing values, validate records and calculate total sales amounts.
3. **Load:** Store the cleaned data in a PostgreSQL database.
4. **Analyse:** Use SQL queries to analyse revenue, product performance, regional sales and quantities sold.

## Database

The project uses PostgreSQL with a database named `retail_data` and a sales table containing:

- Sale ID
- Order ID
- Product Name
- Category
- Quantity
- Unit Price
- Total Amount
- Sale Date
- Customer ID
- Region

## Running the Pipeline

After installing the required dependencies and configuring your database connection in a local `.env` file, run:

```bash
python run_pipeline.py
```

This automatically executes the data cleaning and data loading scripts.

## SQL Analysis

The project includes SQL queries for:

- Viewing sales records.
- Calculating total revenue.
- Calculating total quantity sold.
- Analysing revenue by product.
- Analysing revenue by region.
- Comparing product sales quantities.

## Project Status

The initial pipeline has been executed successfully, with 10 retail sales records loaded into PostgreSQL.

## Author

**ADEKAN PAUL OLUMIDE**

GitHub: [BIGMIDE-hub](https://github.com/BIGMIDE-hub)
