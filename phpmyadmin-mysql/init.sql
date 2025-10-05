-- ============================================
-- LAB: Designing a User–Order Database
-- Starter SQL File
-- ============================================

-- Step 1: Create a new database
CREATE DATABASE IF NOT EXISTS user_orders_lab;
USE user_orders_lab;

-- Step 2: Create the users table
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Step 3: Create the orders table
CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    product_name VARCHAR(150) NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id)
);

-- Step 4: Starter data (insert a few example rows)
INSERT INTO users (name, email) VALUES
('Alice Johnson', 'alice@example.com'),
('Bob Smith', 'bob@example.com'),
('Charlie Lee', 'charlie@example.com');

INSERT INTO orders (user_id, product_name, amount) VALUES
(1, 'Laptop', 1200.00),
(1, 'Mouse', 25.50),
(2, 'Monitor', 300.00);

-- Students will build queries below
-- ============================================
-- Task 1: Display all users
-- Task 2: Display all orders with user names
-- Task 3: Show total spending per user
-- Task 4: Find users who have made more than one order
-- Task 5: Find the most expensive order and its user
-- ============================================
