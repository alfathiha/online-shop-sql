CREATE DATABASE online_shop;
USE online_shop;
-- product categories
CREATE TABLE categories (
  category_id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL UNIQUE
);
-- product details and stock 
CREATE TABLE products (
  product_id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(150) NOT NULL,
  category_id INT NOT NULL,
  price DECIMAL(10,2) NOT NULL,
  stock INT NOT NULL,
  FOREIGN KEY (category_id) REFERENCES categories(category_id)
);
-- customer information 
CREATE TABLE customers (
  customer_id INT AUTO_INCREMENT PRIMARY KEY,
  first_name VARCHAR(80) NOT NULL,
  last_name VARCHAR(80),
  email VARCHAR(150),
  phone VARCHAR(30)
);
-- customer order table
CREATE TABLE orders (
  order_id INT AUTO_INCREMENT PRIMARY KEY,
  customer_id INT NOT NULL,
  order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
  status VARCHAR(20) DEFAULT 'pending',
  FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);
-- order details 
CREATE TABLE order_items (
  order_item_id INT AUTO_INCREMENT PRIMARY KEY,
  order_id INT NOT NULL,
  product_id INT NOT NULL,
  quantity INT NOT NULL,
  unit_price DECIMAL(10,2) NOT NULL,
  FOREIGN KEY (order_id) REFERENCES orders(order_id),
  FOREIGN KEY (product_id) REFERENCES products(product_id)
);
-- insert categories name 
INSERT INTO categories (name) VALUES
('Hair Accessories'),
('Jewelry'),
('Small Bags'),
('Makeup');
-- insert product details and stock 
INSERT INTO products (name, category_id, price, stock) VALUES
('Pearl Hair Clip', 1, 120.00, 25),
('Velvet Scrunchie', 1, 60.00, 50),
('Gold Hairband', 1, 100.00, 30),
('Minimal Hoop Earrings', 2, 180.00, 15),
('Layered Necklace', 2, 350.00, 10),
('Silver Bracelet', 2, 200.00, 20),
('Mini Crossbody Bag', 3, 450.00, 8),
('Cute Coin Pouch', 3, 90.00, 30),
('Matte Lip Tint', 4, 150.00, 40),
('Pressed Powder Compact', 4, 220.00, 20);
-- insert customer information
INSERT INTO customers (first_name, last_name, email, phone) VALUES
('Al', 'Fathiha', 'alfathiha639@gmail.com', '01600005103'),
('Nabila', 'Tabassum', 'nabilatabassum112@gmail.com', '01515674810'),
('Samin', 'Mahmud', 'saminmahmud016@gmail.com', '01691783525');

-- insert a order for customer 1
INSERT INTO orders (customer_id, status) VALUES (1, 'confirmed');

SET @order_id = LAST_INSERT_ID();

-- insert order item for customer 1
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
(@order_id, 1, 2, 120.00), 
(@order_id, 6, 1, 200.00); 

-- insert a order for customer 2
INSERT INTO orders (customer_id, status) VALUES (2, 'pending');

SET @order_id2 = LAST_INSERT_ID();

-- insert order item for customer 2
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
(@order_id2, 3, 1, 100.00),  
(@order_id2, 9, 3, 150.00);

SELECT products.name, categories.name AS category, products.price, products.stock
FROM products
JOIN categories
ON products.category_id = categories.category_id;

SELECT orders.order_id, orders.order_date, orders.status
FROM orders
WHERE orders.customer_id = 1;

SELECT orders.order_id, orders.order_date, orders.status
FROM orders
WHERE orders.customer_id = 2;

SELECT products.name, products.stock
FROM products
WHERE products.stock <= 10;

SELECT order_items.order_id, SUM(order_items.quantity * order_items.unit_price) AS total_amount
FROM order_items
GROUP BY order_items.order_id;
-- total sale per month
SELECT DATE_FORMAT(orders.order_date, '%Y-%m') AS month, 
SUM(order_items.quantity * order_items.unit_price) AS monthly_sales
FROM orders
JOIN order_items ON orders.order_id = order_items.order_id
GROUP BY month
ORDER BY month;
