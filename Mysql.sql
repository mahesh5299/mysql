
CREATE DATABASE ecommerce;

-- Switch to the ecommerce database

USE ecommerce;

-- Create the customers table to store customer information

CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,  -- Unique identifier for each customer (auto-incremented)
    name VARCHAR(100),                   -- Customer's name
    email VARCHAR(100),                  -- Customer's email address
    address VARCHAR(255)                 -- Customer's address
);

-- Create the products table to store product details

CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,  -- Unique identifier for each product (auto-incremented)
    name VARCHAR(100),                   -- Product's name
    price DECIMAL(10, 2),                 -- Product's price (decimal format for currency)
    description TEXT                     -- Product's description
);
-- Create the orders table to store order information

CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,   -- Unique identifier for each order (auto-incremented)
    customer_id INT,                     -- Foreign key referencing the customer who placed the order
    order_date DATE,                     -- The date when the order was placed
    total_amount DECIMAL(10, 2),         -- The total amount of the order
    FOREIGN KEY (customer_id) REFERENCES customers(id)  -- Foreign key constraint on customer_id
);
-- Insert sample customers

INSERT INTO customers (name, email, address)
VALUES
    ('Alice Johnson', 'alice@example.com', '123 Maple St'),
    ('Bob Smith', 'bob@example.com', '456 Oak St'),
    ('Charlie Brown', 'charlie@example.com', '789 Pine St');

-- Insert sample products

INSERT INTO products (name, price, description)
VALUES
    ('Product A', 50.00, 'High quality product A'),
    ('Product B', 30.00, 'Affordable product B'),
    ('Product C', 40.00, 'Moderate price product C');

-- Insert sample orders

INSERT INTO orders (customer_id, order_date, total_amount)
VALUES
    (1, '2024-12-01', 150.00),   -- Order placed by Alice
    (2, '2024-12-15', 200.00),   -- Order placed by Bob
    (1, '2024-12-18', 120.00),   -- Order placed by Alice
    (3, '2024-12-20', 175.00);   -- Order placed by Charlie


-- Retrieve customers who placed an order in the last 30 days

SELECT DISTINCT c.name, c.email
FROM customers c
JOIN orders o ON c.id = o.customer_id
WHERE o.order_date > CURDATE() - INTERVAL 30 DAY;

-- Calculate the total amount spent by each customer across all their orders

SELECT c.name, SUM(o.total_amount) AS total_spent
FROM customers c
JOIN orders o ON c.id = o.customer_id
GROUP BY c.id;

-- Update the price of Product C to 45.00

UPDATE products
SET price = 45.00
WHERE name = 'Product C';

-- Add a discount column to the products table

ALTER TABLE products
ADD COLUMN discount DECIMAL(5, 2) DEFAULT 0.00;  -- Discount default value is 0.00

-- Retrieve the top 3 products with the highest price

SELECT * FROM products
ORDER BY price DESC
LIMIT 3;

-- Get the names of customers who ordered Product A
SELECT DISTINCT c.name
FROM customers c
JOIN orders o ON c.id = o.customer_id
JOIN order_items oi ON o.id = oi.order_id
JOIN products p ON oi.product_id = p.id
WHERE p.name = 'Product A';

-- Retrieve customer's name and the order date for each order

SELECT c.name, o.order_date
FROM customers c
JOIN orders o ON c.id = o.customer_id;

-- Retrieve orders with a total amount greater than 150.00

SELECT * FROM orders
WHERE total_amount > 150.00;

-- Create a new table for order items, linking orders and products

CREATE TABLE order_items (
    id INT AUTO_INCREMENT PRIMARY KEY,  -- Unique identifier for each order item
    order_id INT,                       -- Foreign key referencing the order
    product_id INT,                     -- Foreign key referencing the product
    quantity INT,                       -- Quantity of the product in the order
    FOREIGN KEY (order_id) REFERENCES orders(id),  -- Link to the orders table
    FOREIGN KEY (product_id) REFERENCES products(id)  -- Link to the products table
);

-- Insert sample order items (products ordered within each order)

INSERT INTO order_items (order_id, product_id, quantity)
VALUES
    (1, 1, 2),   -- 2 units of Product A in Order 1
    (1, 2, 1),   -- 1 unit of Product B in Order 1
    (2, 3, 5),   -- 5 units of Product C in Order 2
    (3, 1, 1);   -- 1 unit of Product A in Order 3

-- Retrieve the average total amount for all orders

SELECT AVG(total_amount) AS average_order_total
FROM orders;

