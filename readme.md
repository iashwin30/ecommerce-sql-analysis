E-Commerce Sales & Customer Order Management System

Project Overview

This project focuses on analyzing an E-Commerce business using SQL and PostgreSQL. The objective is to design a relational database, manage customer and product information, and extract meaningful business insights through SQL queries.

The project covers real-world business scenarios involving customer orders, product sales, revenue analysis, payment tracking, and order management.

Tools & Technologies

Database: PostgreSQL

Language: SQL

IDE: Visual Studio Code / pgAdmin

Dataset: Custom E-Commerce Dataset

Database Structure

The database consists of five relational tables:

Table

Description

Customers

Stores customer information

Products

Stores product details, categories, prices and stock

Orders

Maintains customer order information

Order Items

Stores individual products associated with each order

Payments

Contains payment methods, amounts and payment statuses

Entity Relationships

Customers → Orders (One-to-Many)

Orders → Order Items (One-to-Many)

Products → Order Items (One-to-Many)

Orders → Payments (One-to-Many)

Dataset Overview

Table

Records

Customers

150

Products

100

Orders

120

Order Items

254

Payments

120

Total

744

SQL Concepts Covered

1. Basic SQL Operations

SELECT and WHERE

Filtering records

Sorting data using ORDER BY

Pattern matching using LIKE

UPDATE statements

DELETE statements

2. Aggregate Functions

SUM()

AVG()

COUNT()

MIN()

MAX()

GROUP BY

HAVING

Business analysis:

Calculate total revenue.

Find average product price.

Count total orders.

Identify the highest-selling product.

Calculate category-wise sales.

Find total orders placed by each customer.

3. Joins

INNER JOIN

LEFT JOIN

Multi-table joins

Business analysis:

Display customer names with order details.

Display product names and quantities sold.

Identify customers who have never placed an order.

Display order details with payment information.

Generate a complete customer, product, order and payment report.

4. Subqueries

Find products priced above the average product price.

Identify customers who placed more orders than the average.

Find the second-highest product price.

Find customers who have placed at least one order.

Identify products that have never been ordered.

5. Window Functions

RANK()

ROW_NUMBER()

Running totals

Customer revenue ranking

Category-wise sales contribution

6. Common Table Expressions (CTEs)

Top 5 customers by purchase amount.

Monthly revenue analysis.

Customers with more than three orders.

Category-wise sales performance.

7. CASE WHEN

Customer segmentation based on purchase amount.

Product price categorization.

Payment status classification.

Order status categorization.

8. Views & Stored Procedures

Customer order details view.

Monthly sales summary view.

Retrieve orders using customer ID.

Update product prices.

Insert customer records.

Delete cancelled orders.

Key Business Insights

The project is designed to answer practical business questions such as:

Which products generate the highest sales?

Which product categories contribute the most revenue?

Who are the customers with the highest purchase activity?

Which customers have never placed an order?

What is the distribution of successful, failed and pending payments?

How does revenue change over time?

Project Structure

E-Commerce-SQL-Project/
│
├── Dataset/
│   ├── customers.csv
│   ├── products.csv
│   ├── orders.csv
│   ├── order_items.csv
│   └── payments.csv
│
├── SQL/
│   ├── 01_Table_Creation.sql
│   ├── 02_Basic_Operations.sql
│   ├── 03_Aggregate_Functions.sql
│   ├── 04_Joins.sql
│   ├── 05_Subqueries.sql
│   ├── 06_Window_Functions.sql
│   ├── 07_CTE.sql
│   └── 08_Case_Views_Procedures.sql
│
└── README.md

Note: Update the filenames in this structure to match the actual files in your GitHub repository.

Project Status

🚧 In Progress

Currently working on SQL Joins and multi-table business reporting. Additional concepts, including subqueries, window functions, CTEs, views and stored procedures, will be implemented as the project progresses.

Learning Outcomes

Designed a relational database using PostgreSQL.

Practiced primary keys and foreign key relationships.

Developed SQL queries for business analysis.

Applied aggregate functions and different types of joins.

Learned to retrieve insights from multiple related tables.

Improved SQL problem-solving skills using real-world business scenarios.

Author

Raghunath

Aspiring Data Analyst | SQL | PostgreSQL | Python | Power BI | Excel

⭐ If you find this project useful, feel free to explore the repository.
