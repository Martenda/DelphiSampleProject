--
-- Script was generated for MySQL, Version 10.0.150.0
-- Server version: 8.0.41
--

--
-- Disable foreign keys
--
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;

--
-- Set SQL mode
--
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;

--
-- Set default database
--
USE sample_project_db;

--
-- Drop table `order_items`
--
DROP TABLE IF EXISTS order_items;

--
-- Drop table `products`
--
DROP TABLE IF EXISTS products;

--
-- Drop table `orders`
--
DROP TABLE IF EXISTS orders;

--
-- Drop table `customers`
--
DROP TABLE IF EXISTS customers;

--
-- Set default database
--
USE sample_project_db;

--
-- Create table `customers`
--
CREATE TABLE customers (
  id int NOT NULL AUTO_INCREMENT,
  name varchar(255) NOT NULL,
  email varchar(255) NOT NULL,
  phone varchar(50) DEFAULT NULL,
  PRIMARY KEY (id)
)
ENGINE = INNODB,
AUTO_INCREMENT = 13,
AVG_ROW_LENGTH = 1489,
CHARACTER SET utf8mb4,
COLLATE utf8mb4_unicode_ci,
ROW_FORMAT = DYNAMIC;

--
-- Create index `email` on table `customers`
--
ALTER TABLE customers
ADD UNIQUE INDEX email (email);

--
-- Create table `orders`
--
CREATE TABLE orders (
  id int NOT NULL AUTO_INCREMENT,
  customer_id int NOT NULL,
  order_date datetime NOT NULL,
  PRIMARY KEY (id)
)
ENGINE = INNODB,
AUTO_INCREMENT = 41,
AVG_ROW_LENGTH = 1638,
CHARACTER SET utf8mb4,
COLLATE utf8mb4_unicode_ci,
ROW_FORMAT = DYNAMIC;

--
-- Create foreign key
--
ALTER TABLE orders
ADD CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id)
REFERENCES customers (id) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Create table `products`
--
CREATE TABLE products (
  id int NOT NULL AUTO_INCREMENT,
  code varchar(50) NOT NULL,
  name varchar(255) NOT NULL,
  price decimal(10, 2) NOT NULL,
  stock_quantity int NOT NULL DEFAULT 0,
  PRIMARY KEY (id)
)
ENGINE = INNODB,
AUTO_INCREMENT = 11,
AVG_ROW_LENGTH = 1638,
CHARACTER SET utf8mb4,
COLLATE utf8mb4_unicode_ci,
ROW_FORMAT = DYNAMIC;

--
-- Create index `code` on table `products`
--
ALTER TABLE products
ADD UNIQUE INDEX code (code);

--
-- Create table `order_items`
--
CREATE TABLE order_items (
  id int NOT NULL AUTO_INCREMENT,
  order_id int NOT NULL,
  product_id int NOT NULL,
  quantity int NOT NULL,
  unit_price decimal(10, 2) NOT NULL,
  PRIMARY KEY (id)
)
ENGINE = INNODB,
AUTO_INCREMENT = 79,
CHARACTER SET utf8mb4,
COLLATE utf8mb4_unicode_ci,
ROW_FORMAT = DYNAMIC;

--
-- Create foreign key
--
ALTER TABLE order_items
ADD CONSTRAINT fk_items_order FOREIGN KEY (order_id)
REFERENCES orders (id) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Create foreign key
--
ALTER TABLE order_items
ADD CONSTRAINT fk_items_product FOREIGN KEY (product_id)
REFERENCES products (id) ON DELETE CASCADE ON UPDATE CASCADE;

-- 
-- Dumping data for table customers
--
INSERT INTO customers VALUES
(1, 'John Smith', 'john.smith@example.com', '+1-555-1234'),
(2, 'Mary Johnson', 'mary.johnson@example.com', '+1-555-5678'),
(3, 'Robert Brown', 'robert.brown@example.com', '+1-555-8765'),
(4, 'Linda White', 'linda.white@example.com', '+1-555-4321'),
(5, 'Michael Davis', 'michael.davis@example.com', '+1-555-1122'),
(6, 'Patricia Miller', 'patricia.miller@example.com', '+1-555-3344'),
(7, 'James Wilson', 'james.wilson@example.com', '+1-555-5566'),
(8, 'Barbara Taylor', 'barbara.taylor@example.com', '+1-555-7788'),
(9, 'William Anderson', 'william.anderson@example.com', '+1-555-9900'),
(10, 'Elizabeth Thomas', 'elizabeth.thomas@example.com', '+1-555-2244');

-- 
-- Dumping data for table products
--
INSERT INTO products VALUES
(1, 'P001', 'Laptop 15"', 850.00, 20),
(2, 'P002', 'Wireless Mouse', 25.50, 100),
(3, 'P003', 'Mechanical Keyboard', 75.00, 50),
(4, 'P004', '27" Monitor', 230.00, 30),
(5, 'P005', 'USB-C Hub', 45.00, 75),
(6, 'P006', 'External SSD 1TB', 120.00, 40),
(7, 'P007', 'Smartphone 6.5"', 600.00, 15),
(8, 'P008', 'Bluetooth Headphones', 80.00, 60),
(9, 'P009', 'Webcam HD 1080p', 50.00, 70),
(10, 'P010', 'Gaming Chair', 200.00, 10);

-- 
-- Dumping data for table orders
--
INSERT INTO orders VALUES
(1, 1, '2025-07-01 00:00:00'),
(2, 2, '2025-07-01 00:00:00'),
(3, 3, '2025-07-01 00:00:00'),
(4, 4, '2025-07-02 00:00:00'),
(5, 5, '2025-07-03 00:00:00'),
(6, 6, '2025-07-03 00:00:00'),
(7, 7, '2025-07-15 00:00:00'),
(8, 8, '2025-07-15 00:00:00'),
(9, 9, '2015-07-17 00:00:00'),
(10, 10, '2025-07-17 00:00:00');

-- 
-- Dumping data for table order_items
--
INSERT INTO order_items VALUES
(1, 1, 1, 1, 850.00),
(2, 1, 2, 2, 25.50),
(3, 1, 3, 1, 75.00),
(4, 2, 4, 2, 230.00),
(5, 2, 5, 3, 45.00),
(6, 3, 6, 1, 120.00),
(7, 3, 7, 2, 600.00),
(8, 3, 8, 1, 80.00),
(9, 4, 9, 1, 50.00),
(10, 5, 2, 5, 25.50),
(11, 5, 5, 2, 45.00),
(12, 5, 3, 1, 75.00),
(13, 5, 10, 2, 200.00),
(14, 5, 1, 1, 850.00),
(15, 5, 8, 3, 80.00),
(16, 5, 6, 2, 120.00),
(17, 6, 4, 1, 230.00),
(18, 7, 7, 1, 600.00),
(19, 8, 9, 4, 50.00),
(20, 8, 10, 2, 200.00),
(21, 8, 3, 1, 75.00),
(22, 9, 1, 1, 850.00),
(23, 9, 5, 3, 45.00),
(24, 9, 2, 2, 75.00),
(25, 10, 8, 2, 80.00),
(26, 10, 4, 1, 230.00);

--
-- Restore previous SQL mode
--
/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;

--
-- Enable foreign keys
--
/*!40014 SET FOREIGN_KEY_CHECKS = @OLD_FOREIGN_KEY_CHECKS */;