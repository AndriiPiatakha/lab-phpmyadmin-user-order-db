-- ============================================
-- SOLUTION: Designing a User–Order Database
-- ============================================

CREATE DATABASE IF NOT EXISTS user_orders_lab;
USE user_orders_lab;

-- Create users table
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Create orders table
CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    product_name VARCHAR(150) NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id)
);

-- Insert sample users
INSERT INTO users (name, email) VALUES
('Alice Johnson', 'alice@example.com'),
('Bob Smith', 'bob@example.com'),
('Charlie Lee', 'charlie@example.com'),
('Diana Wells', 'diana@example.com');

-- Insert sample orders
INSERT INTO orders (user_id, product_name, amount) VALUES
(1, 'Laptop', 1200.00),
(1, 'Mouse', 25.50),
(2, 'Monitor', 300.00),
(2, 'Keyboard', 75.00),
(3, 'Desk Lamp', 40.00),
(4, 'Smartphone', 900.00),
(4, 'Case', 15.00);

-- Task 1: Display all users
SELECT * FROM users;

-- Task 2: Display all orders with user names
SELECT o.id AS order_id, u.name AS customer, o.product_name, o.amount
FROM orders o
JOIN users u ON o.user_id = u.id
ORDER BY customer;

-- Task 3: Show total spending per user
SELECT u.name AS customer, SUM(o.amount) AS total_spent
FROM users u
JOIN orders o ON o.user_id = u.id
GROUP BY customer
ORDER BY total_spent DESC;

-- Task 4: Find users who have made more than one order
SELECT u.name AS customer, COUNT(o.id) AS order_count
FROM users u
JOIN orders o ON u.id = o.user_id
GROUP BY customer
HAVING order_count > 1;

-- Task 5: Find the most expensive order and its user
SELECT u.name AS customer, o.product_name, o.amount
FROM orders o
JOIN users u ON u.id = o.user_id
WHERE o.amount = (SELECT MAX(amount) FROM orders);