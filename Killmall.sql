CREATE DATABASE Killmall;
USE Killmall;

-- CUSTOMERS TABLE (5+ columns)
CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(20),
    address VARCHAR(255)
  
);

-- PRODUCTS TABLE (5+ columns)
CREATE TABLE products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    description TEXT,
    price DECIMAL(10,2),
    stock INT,
    category VARCHAR(50)
);

-- ORDERS TABLE (5+ columns)
CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20) DEFAULT 'Pending',
    total_amount DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- ORDER ITEMS TABLE (5+ columns)
CREATE TABLE order_items (
    item_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    unit_price DECIMAL(10,2),
    subtotal DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

--Populating the database
INSERT INTO customers (first_name, last_name, email, phone, address)
VALUES
('Alice', 'Mumbi', 'alice@gmail.com', '0712345678', 'Nairobi, Kenya'),
('John', 'Doe', 'john@gmail.com', '0798765432', 'Thika Road, Nairobi');

INSERT INTO products (product_name, description, price, stock, category)
VALUES
('Smartphone A1', '4GB RAM, 64GB Storage', 15000, 10, 'Electronics'),
('Laptop Pro', 'Intel i7, 16GB RAM', 60000, 5, 'Computers'),
('Earbuds X', 'Bluetooth 5.0 Wireless', 2500, 40, 'Accessories');

INSERT INTO orders (customer_id, total_amount)
VALUES
(1, 32500),
(2, 60000);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, subtotal)
VALUES
(1, 1, 2, 15000, 30000),
(1, 3, 1, 2500, 2500),
(2, 2, 1, 60000, 60000);

--Joins
--inner join example
SELECT customers.first_name, orders.order_id
FROM customers
INNER JOIN orders ON customers.customer_id = orders.customer_id;

--left join example it keeps all records from left table
SELECT customers.first_name, orders.order_id
FROM customers
LEFT JOIN orders ON customers.customer_id = orders.customer_id;
--right join example it keeps all records from right table
SELECT customers.first_name, orders.order_id
FROM customers
RIGHT JOIN orders ON customers.customer_id = orders.customer_id;

--full join example it keeps all records from both tables
SELECT customers.first_name, orders.order_id
FROM customers
FULL JOIN orders ON customers.customer_id = orders.customer_id;


--Queries
select * from customers;-- View all customers
select * from products;
select * from orders;
select * from order_items;

-- Join Query: Get all orders with customer names and product details
SELECT 
    o.order_id,
    c.first_name,n,
    c.last_name,
    p.product_name,
    oi.quantity,
    oi.unit_price,
    oi.subtotal
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id;


-- Query 3: Show all orders with the customer who placed them
-- Uses INNER JOIN to combine orders and customers
SELECT o.order_id, o.order_date, o.status, c.first_name, c.last_name, o.total_amount
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id;


-- Query 4: List products in each order
-- Joins orders, order_items, and products
-- Shows which customer bought which product and the quantity
SELECT o.order_id, c.first_name, c.last_name, p.product_name, oi.quantity, oi.unit_price, oi.subtotal
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id;

-- Query 5: Calculate total sales for each product
-- Sums subtotal from order_items grouped by product
SELECT p.product_name, SUM(oi.subtotal) AS total_sales
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_sales DESC;

-- Query 6: Find customers who have never placed an order
-- Uses LEFT JOIN and checks for NULL in orders
SELECT c.customer_id, c.first_name, c.last_name, c.email
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

