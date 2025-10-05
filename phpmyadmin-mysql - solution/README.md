# Designing a User–Order Database with Joins and Aggregations

## Overview
In this lab, you will create a MySQL database that models a simple e-commerce system.
The focus is on understanding **one-to-many relationships** between tables (`users` → `orders`) and practicing SQL queries that combine and summarize data.

You’ll complete this lab entirely inside **PHPMyAdmin**, using the SQL window to create tables, insert data, and run queries.

## Goals
- Create relational tables with proper primary and foreign keys.
- Populate tables with realistic test data.
- Explore joins, filtering, and aggregations using SQL.

## Tasks
1.	Create Database and Tables — Create user_orders_lab, tables users and orders with PK/FK.
2.	Insert Initial Data — Insert at least 4 users and 6–8 orders (≥1 user with multiple orders).
3.	Sanity Check — SELECT * from both tables to confirm data.
4.	Join Orders with Users — Show order_id, customer_name, product_name, amount using JOIN.
5.	Total Spending per User — SUM(amount) per user with GROUP BY, sort by total desc.
6.	Advanced Filters — Show users with more than one order (HAVING COUNT(o.id) > 1) and find the most expensive order using a subquery.


## Getting Started
1. Open **PHPMyAdmin** from the Lab environment.
2. Use the **SQL** tab to execute statements from this lab.
3. The file `init.sql` contains an empty database creation script to get you started.

## Services
- PHPMyAdmin: port 8080
- MySQL: port 3306 (localhost)

## Login Info
- Host: 127.0.0.1  
- User: labsuser  
- Password: labsuser

