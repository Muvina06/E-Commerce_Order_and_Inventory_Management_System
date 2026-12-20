E-Commerce Order and Inventory Management System

Project Overview
The E-Commerce Order and Inventory Management System is a database project developed using MySQL. It is designed to manage the complete order process of an online shopping platform, including customer details, products, shopping carts, orders, payments, inventory, shipments, and returns.

The project focuses on database design, SQL queries, automation, and sales analysis.

Technologies Used
- MySQL
- MySQL Workbench
- SQL

Database Name
`ecommerce_db`

Database Tables
The project contains 11 tables:

1. Customers
2. Categories
3. Products
4. Cart
5. Cart_Items
6. Orders
7. Order_Items
8. Payments
9. Inventory
10. Shipments
11. Returns

Key Features
- Customer registration and management
- Product and category management
- Shopping cart management
- Order placement and tracking
- Payment status management
- Inventory and stock monitoring
- Automatic stock reduction after orders
- Stock restoration after approved returns
- Shipment and delivery tracking
- Return and refund management
- Customer purchase history
- Monthly sales and revenue reports
- Top-selling product analysis

SQL Concepts Implemented

Basic SQL
- CREATE, INSERT, SELECT
- UPDATE and DELETE
- WHERE, ORDER BY, GROUP BY
- Aggregate functions

Advanced SQL
- INNER JOIN and LEFT JOIN
- Subqueries
- Common Table Expressions (CTE)
- Views
- Stored Procedures
- Triggers
- Transactions (COMMIT, ROLLBACK, SAVEPOINT)
- Window Functions (RANK, DENSE_RANK, ROW_NUMBER)
- Indexing and EXPLAIN
- CASE and COALESCE

Project Structure

E-Commerce-Order-Inventory-Management/
│
├── README.md
├── database/
│   ├── ecommerce_schema.sql
│   └── sample_data.sql
│
├── diagrams/
│   └── ER_Diagram.png
│
└── screenshots/
    ├── Database_Created.png
    ├── Tables_Created.png
    ├── Product_Category_Join.png
    ├── Customer_Order_Details.png
    ├── Inventory_Management.png
    ├── Stored_Procedure.png
    ├── Triggers.png
    └── Sales_Reports.png


How to Run the Project

1. Install MySQL Server and MySQL Workbench.
2. Clone or download this repository.
3. Open MySQL Workbench.
4. Create the database:

//sql
CREATE DATABASE ecommerce_db;
USE ecommerce_db;


5. Execute the SQL files from the database folder in the correct order.
6. Run the queries to explore the database operations and reports.

Learning Outcomes
- Understanding relational database design.
- Creating tables with primary and foreign keys.
- Writing SQL queries using joins and subqueries.
- Implementing stored procedures and triggers.
- Managing transactions and inventory updates.
- Generating reports using advanced SQL concepts.

Project Status
Completed – MySQL Database Project.
