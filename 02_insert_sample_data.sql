-- Synthetic sample records for SQL practice
USE week3_retail_analysis;

INSERT INTO customers (customer_id, customer_name, country) VALUES
(1, 'Aarav Shah', 'India'),
(2, 'Mia Patel', 'India'),
(3, 'Noah Smith', 'United Kingdom'),
(4, 'Emma Brown', 'United States'),
(5, 'Liam Wilson', 'United Kingdom');

INSERT INTO products (product_id, product_name, category) VALUES
(101, 'Wireless Mouse', 'Electronics'),
(102, 'USB-C Cable', 'Accessories'),
(103, 'Desk Lamp', 'Home'),
(104, 'Notebook Set', 'Stationery'),
(105, 'Bluetooth Speaker', 'Electronics');

INSERT INTO orders (order_id, customer_id, order_date, order_status) VALUES
(1001, 1, '2026-01-05', 'Completed'),
(1002, 2, '2026-01-12', 'Completed'),
(1003, 3, '2026-02-03', 'Completed'),
(1004, 1, '2026-02-18', 'Pending'),
(1005, 4, '2026-03-02', 'Completed'),
(1006, 5, '2026-03-11', 'Cancelled'),
(1007, 2, '2026-03-20', 'Completed');

INSERT INTO order_items (order_item_id, order_id, product_id, quantity, unit_price) VALUES
(1, 1001, 101, 2, 650.00),
(2, 1001, 102, 3, 180.00),
(3, 1002, 104, 2, 250.00),
(4, 1003, 105, 1, 2200.00),
(5, 1004, 103, 1, 950.00),
(6, 1005, 101, 1, 650.00),
(7, 1005, 105, 1, 2200.00),
(8, 1006, 102, 5, 180.00),
(9, 1007, 103, 2, 950.00),
(10, 1007, 104, 1, 250.00);
