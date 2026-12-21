# E-Commerce SQL Analysis

A PostgreSQL project exploring e-commerce customers, products, orders, sales, and payments through practical SQL queries.

## Project Overview

The goal of this project is to build a relational e-commerce database and use SQL to answer business questions about sales performance, customer activity, products, and payments.

## Tools

- **Database:** PostgreSQL
- **Language:** SQL
- **Editor:** Visual Studio Code / pgAdmin
- **Dataset:** Custom e-commerce dataset

## Database Schema

The database contains five related tables:

| Table | Purpose |
|---|---|
| `customers` | Customer details |
| `products` | Product names, categories, prices, and stock |
| `orders` | Customer orders, dates, and order statuses |
| `order_items` | Products and quantities included in each order |
| `payments` | Payment methods, amounts, and payment statuses |

### Table Relationships

- `customers` → `orders` (one-to-many)
- `orders` → `order_items` (one-to-many)
- `products` → `order_items` (one-to-many)
- `orders` → `payments` (one-to-many)

## Dataset Summary

| Table | Records |
|---|---:|
| Customers | 150 |
| Products | 100 |
| Orders | 120 |
| Order Items | 254 |
| Payments | 120 |
| **Total** | **744** |

## SQL Tasks & Questions

The project follows the practical assignment and is organised into eight task groups, covering beginner to advanced PostgreSQL concepts.

### Task 1 – Basic SQL Operations
1. Display all customers from Chennai.
2. Find products whose price is greater than ₹1,000.
3. Display orders placed during a particular month.
4. Find customers whose names start with `A`.
5. Update the stock quantity of a particular product.
6. Delete cancelled test orders.

**Concepts:** `SELECT`, `WHERE`, filtering, `LIKE`, `UPDATE`, and `DELETE`.

### Task 2 – Aggregate Functions
1. Calculate total revenue.
2. Find the average product price.
3. Count the total number of orders.
4. Find the highest-selling product.
5. Calculate total sales category-wise.
6. Find the total orders placed by each customer.

**Concepts:** `SUM()`, `AVG()`, `COUNT()`, `MIN()`, `MAX()`, `GROUP BY`, and `HAVING`.

### Task 3 – Joins
1. Display customer names along with their order details.
2. Display product names and their quantities sold.
3. Find customers who have never placed an order.
4. Display order details along with payment information.
5. Generate a complete report containing customer, product, order, and payment details.

**Concepts:** `INNER JOIN`, `LEFT JOIN`, and multi-table joins.

### Task 4 – Subqueries
1. Find products whose price is greater than the average product price.
2. Find customers who placed more orders than the average number of orders per customer.
3. Find the second-highest product price.
4. Find customers who have placed at least one order.
5. Find products that have never been ordered.

**Concepts:** Scalar and correlated subqueries, `IN`, `EXISTS`, and comparison operators.

### Task 5 – Window Functions
1. Rank products based on total sales.
2. Find the top 3 customers based on revenue.
3. Calculate the running total of daily sales.
4. Assign row numbers to orders based on order date for each customer.
5. Find each product's sales contribution within its category.

**Concepts:** `RANK()`, `DENSE_RANK()`, `ROW_NUMBER()`, and aggregate window functions.

### Task 6 – Common Table Expressions (CTEs)
1. Find the top 5 customers based on total purchase amount.
2. Calculate monthly revenue.
3. Identify customers who placed more than 3 orders.
4. Find category-wise sales performance.

**Concepts:** `WITH` clause, CTEs, aggregation, and multi-step queries.

### Task 7 – CASE WHEN
1. Categorize customers based on their purchase amount:
   - Above ₹50,000 – Premium
   - ₹20,000–₹50,000 – Regular
   - Below ₹20,000 – Basic
2. Categorize products based on price.
3. Display payment status as Successful, Failed, or Pending.
4. Categorize orders based on delivery status.

**Concepts:** `CASE`, `WHEN`, `THEN`, `ELSE`, and conditional categorization.

### Task 8 – Views and Stored Procedures
1. Create a view for customer order details.
2. Create a view for monthly sales summary.
3. Create a stored procedure to retrieve orders using customer ID.
4. Create a stored procedure to update product prices.
5. Create a stored procedure to insert new customer records.
6. Create a stored procedure to delete cancelled orders.

**Concepts:** `CREATE VIEW`, stored procedures, parameters, and database operations.

## SQL Skills Practised

- Data retrieval, filtering, sorting, and pattern matching
- Data modification using `UPDATE` and `DELETE`
- Aggregate calculations and grouped analysis
- Relational joins across multiple tables
- Subqueries and nested queries
- Window functions and running totals
- CTEs for readable, multi-step queries
- Conditional logic using `CASE WHEN`
- Views and stored procedures

## Business Questions

This project aims to answer questions such as:

- What is the total revenue?
- Which products sell the most?
- Which product categories generate the highest sales?
- Which customers have never placed an order?
- How many orders has each customer placed?
- What is the payment-status distribution?
- How does revenue change over time?

## Repository Structure

```text
ecommerce-sql-analysis/
├── Dataset/
│   ├── customers.csv
│   ├── products.csv
│   ├── orders.csv
│   ├── order_items.csv
│   └── payments.csv
├── SQL/
│   ├── 01_table_creation.sql
│   ├── 02_basic_operations.sql
│   ├── 03_aggregate_functions.sql
│   ├── 04_joins.sql
│   ├── 05_subqueries.sql
│   ├── 06_window_functions.sql
│   ├── 07_ctes.sql
│   ├── 08_case_when.sql
│   └── 09_views_procedures.sql
├── Screenshots/
│   ├── Task_01_Basic_Operations/
│   ├── Task_02_Aggregate_Functions/
│   ├── Task_03_Joins/
│   ├── Task_04_Subqueries/
│   ├── Task_05_Window_Functions/
│   ├── Task_06_CTE/
│   ├── Task_07_CASE_WHEN/
│   └── Task_08_Views_Procedures/
└── README.md
```

*The structure above is a suggested organization. Adjust filenames and folders to match the files in this repository.*

## Project Status

**In progress.** The project is being completed task by task. SQL scripts and query-output screenshots are organised by task number so each result can be matched to its assignment question.

Update this section as each task is completed. Keep screenshots in the matching `Screenshots/Task_XX_.../` folder, and add only selected highlights to this README to keep it concise.

## Learning Outcomes

- Design relational tables with primary and foreign keys.
- Write SQL queries to retrieve, filter, and summarize data.
- Apply aggregate functions and joins to business scenarios.
- Combine data from multiple tables to build reports.
- Translate business questions into SQL queries.

## Author

**Raghunath**  
Aspiring Data Analyst | SQL | PostgreSQL | Python | Power BI | Excel
