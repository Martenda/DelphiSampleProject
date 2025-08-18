INSERT INTO customers (name, email, phone) VALUES
('John Smith', 'john.smith@example.com', '+1-555-1234'),
('Mary Johnson', 'mary.johnson@example.com', '+1-555-5678'),
('Robert Brown', 'robert.brown@example.com', '+1-555-8765'),
('Linda White', 'linda.white@example.com', '+1-555-4321'),
('Michael Davis', 'michael.davis@example.com', '+1-555-1122'),
('Patricia Miller', 'patricia.miller@example.com', '+1-555-3344'),
('James Wilson', 'james.wilson@example.com', '+1-555-5566'),
('Barbara Taylor', 'barbara.taylor@example.com', '+1-555-7788'),
('William Anderson', 'william.anderson@example.com', '+1-555-9900'),
('Elizabeth Thomas', 'elizabeth.thomas@example.com', '+1-555-2244');

INSERT INTO products (code, name, price, stock_quantity) VALUES
('P001', 'Laptop 15"', 850.00, 20),
('P002', 'Wireless Mouse', 25.50, 100),
('P003', 'Mechanical Keyboard', 75.00, 50),
('P004', '27" Monitor', 230.00, 30),
('P005', 'USB-C Hub', 45.00, 75),
('P006', 'External SSD 1TB', 120.00, 40),
('P007', 'Smartphone 6.5"', 600.00, 15),
('P008', 'Bluetooth Headphones', 80.00, 60),
('P009', 'Webcam HD 1080p', 50.00, 70),
('P010', 'Gaming Chair', 200.00, 10);

INSERT INTO orders (customer_id, order_date) VALUES
(1, '2025-07-01'),
(2, '2025-07-01'),
(3, '2025-07-01'),
(4, '2025-07-02'),
(5, '2025-07-03'),
(6, '2025-07-03'),
(7, '2025-07-15'),
(8, '2025-07-15'),
(9, '2025-07-17'),
(10, '2025-07-17');

INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
-- Order 1
(1, 1, 1, 850.00),
(1, 2, 2, 25.50),
(1, 3, 1, 75.00),

-- Order 2
(2, 4, 2, 230.00),
(2, 5, 3, 45.00),

-- Order 3
(3, 6, 1, 120.00),
(3, 7, 2, 600.00),
(3, 8, 1, 80.00),

-- Order 4
(4, 9, 1, 50.00),

-- Order 5
(5, 2, 5, 25.50),
(5, 5, 2, 45.00),
(5, 3, 1, 75.00),
(5, 10, 2, 200.00),
(5, 1, 1, 850.00),
(5, 8, 3, 80.00),
(5, 6, 2, 120.00),

-- Order 6
(6, 4, 1, 230.00),

-- Order 7
(7, 7, 1, 600.00),

-- Order 8
(8, 9, 4, 50.00),
(8, 10, 2, 200.00),
(8, 3, 1, 75.00),

-- Order 9
(9, 1, 1, 850.00),
(9, 5, 3, 45.00),
(9, 2, 2, 25.50),

-- Order 10
(10, 8, 2, 80.00),
(10, 4, 1, 230.00);
