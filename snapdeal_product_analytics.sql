 1. TABLES

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100),
    city VARCHAR(50)
);

CREATE TABLE sellers (
    seller_id INT PRIMARY KEY,
    seller_name VARCHAR(100),
    city VARCHAR(50)
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    seller_id INT,
    price INT
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE
);

CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT
);

CREATE TABLE shipments (
    shipment_id INT PRIMARY KEY,
    order_id INT,
    courier VARCHAR(50),
    delivery_status VARCHAR(50)
);

-- ================================
-- 2. DATA INSERTION
-- ================================

INSERT INTO customers VALUES
(1,'Amit','Delhi'),
(2,'Neha','Mumbai'),
(3,'Rahul','Bangalore');

INSERT INTO sellers VALUES
(1,'TechWorld','Delhi'),
(2,'FashionHub','Mumbai');

INSERT INTO products VALUES
(1,'Headphones',1,2000),
(2,'Shoes',2,3000),
(3,'Keyboard',1,1500);

INSERT INTO orders VALUES
(101,1,'2025-02-01'),
(102,2,'2025-02-02'),
(103,3,'2025-02-03');

INSERT INTO order_items VALUES
(1,101,1,1),
(2,101,3,1),
(3,102,2,1),
(4,103,1,1);

INSERT INTO shipments VALUES
(1,101,'Delhivery','Delivered'),
(2,102,'EcomExpress','RTO'),
(3,103,'Delhivery','In Transit');

-- ================================
-- 3. PRODUCT ANALYTICS QUERIES
-- ================================

-- A. Full Order Journey
SELECT 
o.order_id, 
c.name AS customer,
p.product_name,
s.seller_name,
sh.courier,
sh.delivery_status
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
JOIN sellers s ON p.seller_id = s.seller_id
JOIN shipments sh ON o.order_id = sh.order_id;

-- B. RTO Analysis by Courier
SELECT 
courier, 
COUNT(*) AS rto_count
FROM shipments
WHERE delivery_status = 'RTO'
GROUP BY courier;

-- C. Seller Performance
SELECT 
s.seller_name, 
COUNT(*) AS total_orders
FROM sellers s
JOIN products p ON s.seller_id = p.seller_id
JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY s.seller_name;
