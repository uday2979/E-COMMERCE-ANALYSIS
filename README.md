# 🛒 Indian E-Commerce Sales and Customer Analytics

## 📌 Project Overview
This project focuses on analyzing Indian e-commerce business data using **MySQL**. The main objective is to understand sales performance, customer purchasing behaviour, product performance, payment transactions, and product returns through SQL queries.

The project uses multiple related tables to perform business analysis and generate meaningful insights that support better business decisions.

## 🎯 Business Objectives
- Analyze overall sales and revenue performance.
- Identify top-selling products and categories.
- Understand customer purchasing behaviour.
- Analyze order trends and payment statuses.
- Identify product returns and their patterns.
- Find high-value customers.
- Support business decisions through data-driven insights.

## 🗂️ Database Tables
The project contains the following tables:

| Table Name | Description |
|---|---|
| Customers | Stores customer information. |
| Products | Contains product details and prices. |
| Orders | Stores customer order information. |
| Order_Items | Contains product quantities and order details. |
| Payments | Stores payment transaction information. |
| Returns | Contains product return information. |

## 🔗 Database Relationships
- Customers → Orders (One-to-Many)
- Orders → Order_Items (One-to-Many)
- Products → Order_Items (One-to-Many)
- Orders → Payments (One-to-Many or One-to-One, depending on the schema)
- Orders → Returns (One-to-Many or One-to-One, depending on the schema)

## 🛠️ Technologies Used
- MySQL
- MySQL Workbench
- SQL

## 💡 SQL Concepts Used
- DDL, DML and DQL
- Primary Key and Foreign Key
- Constraints
- Joins
- Subqueries
- GROUP BY and HAVING
- Aggregate Functions
- Common Table Expressions (CTEs)
- Window Functions
- CASE Statements
- UPDATE and DELETE

## 📊 Business Analysis
The project answers important business questions, including:

1. Which products generate the highest revenue?
2. Who are the top-spending customers?
3. Which product categories have the highest sales?
4. What is the average order value?
5. Which products have the highest return rates?
6. What is the monthly sales performance?
7. Which payment methods are most frequently used?
8. Which customers place the highest number of orders?

## 📈 Key Insights
- Identifies top-performing products and categories.
- Highlights valuable customers based on purchasing behaviour.
- Provides an overview of revenue and order performance.
- Helps identify product return patterns.
- Supports analysis of payment and sales trends.

## 🚀 Project Outcome
This project demonstrates practical SQL skills, relational database management, data analysis, and problem-solving abilities. It helps transform raw e-commerce data into meaningful business insights.

## 👨‍💻 Author
**B.uday**

SQL | Data Analytics | MySQL
