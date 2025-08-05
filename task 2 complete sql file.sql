USE ecommerce_db;
-- Customer Table
CREATE TABLE IF NOT EXISTS Customer (
    customer_id INTEGER PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    address TEXT
);

-- Product Table
CREATE TABLE IF NOT EXISTS Product (
    product_id INTEGER PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    description TEXT,
    price DECIMAL(10,2),
    stock_quantity INT
);

-- Orders Table
CREATE TABLE IF NOT EXISTS Orders (
    order_id INTEGER PRIMARY KEY AUTO_INCREMENT,
    customer_id INTEGER,
    order_date DATE,
    status VARCHAR(50),
    FOREIGN KEY (customer_id) REFERENCES Customer(customer_id)
);

-- OrderItem Table
CREATE TABLE IF NOT EXISTS OrderItem (
    order_item_id INTEGER PRIMARY KEY AUTO_INCREMENT,
    order_id INTEGER,
    product_id INTEGER,
    quantity INT,
    price DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES Product(product_id)
);

-- Payment Table
CREATE TABLE IF NOT EXISTS Payment (
    payment_id INTEGER PRIMARY KEY AUTO_INCREMENT,
    order_id INTEGER,
    payment_date DATE,
    amount DECIMAL(10,2),
    payment_method VARCHAR(50),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id) ON DELETE CASCADE
);

-- 3. Insert Sample Data (with NULLs)

-- Customers (✅ Updated)
INSERT INTO Customer (name, email, phone, address)
VALUES 
('Uday Kumar', 'uday@example.com', '9493389143', 'Vijayawada'),
('Prem Reddy', 'prem@example.com', '9123456780', NULL),
('Chandu Dev', 'chandu@example.com', NULL, 'Hyderabad');

-- Products
INSERT INTO Product (name, description, price, stock_quantity)
VALUES 
('Laptop', 'Dell Inspiron 14"', 55000.00, 10),
('Mobile', NULL, 18000.00, 25),
('Keyboard', 'Wireless Logitech Keyboard', 1200.00, 50);

-- Orders
INSERT INTO Orders (customer_id, order_date, status)
VALUES 
(1, '2025-08-05', 'Pending'),
(2, '2025-08-04', 'Shipped');

-- Order Items
INSERT INTO OrderItem (order_id, product_id, quantity, price)
VALUES 
(1, 1, 1, 55000.00),
(1, 3, 2, 1200.00),
(2, 2, 1, 18000.00);

-- Payments
INSERT INTO Payment (order_id, payment_date, amount, payment_method)
VALUES 
(2, '2025-08-04', 18000.00, 'UPI');

-- 4. Handle NULL Values

-- Find NULLs
SELECT * FROM Customer WHERE phone IS NULL;
SELECT * FROM Product WHERE description IS NULL;

-- Update NULL phone
UPDATE Customer
SET phone = '9000000000'
WHERE phone IS NULL;

-- Delete products without description
DELETE FROM Product
WHERE description IS NULL;

-- 5. Update and Delete with WHERE

-- Update Order status
UPDATE Orders
SET status = 'Delivered'
WHERE order_id = 1;

-- Delete a customer
DELETE FROM Customer
WHERE customer_id = 3;
