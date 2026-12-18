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

## SQL Skills & Analysis

The project is being developed progressively, from foundational SQL to more advanced concepts.

### Basic SQL
- `SELECT`, `WHERE`, and `ORDER BY`
- Pattern matching with `LIKE`
- `UPDATE` and `DELETE`

### Aggregate Functions
- `SUM()`, `AVG()`, `COUNT()`, `MIN()`, and `MAX()`
- `GROUP BY` and `HAVING`
- Revenue, average price, order counts, top-selling products, and category-wise sales

### Joins
- `INNER JOIN` and `LEFT JOIN`
- Joining multiple related tables
- Customer order details
- Products and quantities sold
- Customers with no orders
- Order, product, customer, and payment reporting

### Further Topics — Planned
- **Subqueries:** Above-average product prices, customer order comparisons, and products never ordered
- **Window functions:** Rankings, row numbers, running totals, and sales contribution
- **CTEs:** Top customers, monthly revenue, and category performance
- **CASE WHEN:** Customer, product, payment, and order categorization
- **Views and stored procedures:** Reusable reports and common database operations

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
│   └── 08_case_views_procedures.sql
└── README.md
```

*The structure above is a suggested organization. Adjust filenames and folders to match the files in this repository.*

## Project Status

**In progress** — foundational SQL and aggregate queries have been practised. The current focus is on joins and multi-table reporting. Advanced SQL topics will be added as the project develops.

## Learning Outcomes

- Design relational tables with primary and foreign keys.
- Write SQL queries to retrieve, filter, and summarize data.
- Apply aggregate functions and joins to business scenarios.
- Combine data from multiple tables to build reports.
- Translate business questions into SQL queries.

## Author

**Raghunath**  
Aspiring Data Analyst | SQL | PostgreSQL | Python | Power BI | Excel
