# Week 3 — Business Data Analysis Using SQL

A beginner-friendly SQL project for exploring sales, customers, products, and business performance.

## Database
This starter project uses **MySQL 8.0+**. The SQL is written for MySQL. If your Codomax mentor requires SQL Server, tell me before running it and I can convert the scripts.

## Project objectives
- Create relational tables and load sample business data.
- Query data with `SELECT`, `WHERE`, `ORDER BY`, and `DISTINCT`.
- Summarize performance using `GROUP BY` and aggregate functions.
- Combine related tables using `JOIN`.
- Answer practical business questions with SQL.

## Folder structure
```text
week3-business-data-analysis-sql/
├── README.md
└── sql/
    ├── 01_create_tables.sql
    ├── 02_insert_sample_data.sql
    └── 03_business_analysis_queries.sql
```

## How to run (when you have your laptop)
1. Install MySQL Server and MySQL Workbench, or configure MySQL in VS Code.
2. Open a MySQL query window.
3. Run `sql/01_create_tables.sql`.
4. Run `sql/02_insert_sample_data.sql`.
5. Run queries from `sql/03_business_analysis_queries.sql`, one section at a time.

## Tables
- `customers`: customer details and country.
- `products`: product names and categories.
- `orders`: order date, customer, and status.
- `order_items`: products, quantities, and unit prices per order.

## Business questions
1. What are the total sales and number of orders?
2. Which countries generate the most sales?
3. Which products generate the most revenue?
4. Who are the top customers by spending?
5. How do monthly sales change over time?
6. Which orders are still pending?

## Important note
The included records are **synthetic sample data created for practice**. They are not real company transactions and should not be presented as real business findings. Replace them with an approved dataset if your internship instructions provide one.
