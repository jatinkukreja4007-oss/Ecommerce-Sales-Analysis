CREATE DATABASE sql_practice;
USE sql_practice;
CREATE TABLE customers (
customer_id INT PRIMARY KEY,
customer_name VARCHAR(60),
city VARCHAR(40),
signup_date DATE
);
CREATE TABLE products (
product_id INT PRIMARY KEY,
product_name VARCHAR(60),
category VARCHAR(40),
price DECIMAL(10,2)
);
CREATE TABLE orders (
order_id INT PRIMARY KEY,
customer_id INT,
order_date DATE,
status VARCHAR(20),
FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);
CREATE TABLE order_items (
order_item_id INT PRIMARY KEY,
order_id INT,
product_id INT,
quantity INT,
unit_price DECIMAL(10,2),
FOREIGN KEY (order_id) REFERENCES orders(order_id),
FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO customers VALUES
(1, 'Aarav Shah', 'Mumbai', '2024-01-10'),
(2, 'Diya Patel', 'Pune', '2024-01-15'),
(3, 'Kabir Mehta', 'Mumbai', '2024-02-02'),
(4, 'Anaya Rao', 'Bengaluru', '2024-02-20'),
(5, 'Ishaan Gupta', 'Pune', '2024-03-05'),
(6, 'Sara Khan', 'Delhi', '2024-03-18'),
(7, 'Reyansh Nair', 'Mumbai', '2024-04-01'),
(8, 'Myra Joshi', 'Delhi', '2024-04-12');
INSERT INTO products VALUES
(101, 'Wireless Mouse', 'Electronics', 599.00),
(102, 'Keyboard', 'Electronics', 1299.00),
(103, 'Water Bottle', 'Lifestyle', 399.00),
(104, 'Notebook Set', 'Stationery', 249.00),
(105, 'Desk Lamp', 'Home', 899.00),
(106, 'USB-C Hub', 'Electronics', 1799.00);
INSERT INTO orders VALUES
(1001, 1, '2024-04-01', 'Delivered'),
(1002, 2, '2024-04-03', 'Delivered'),
(1003, 1, '2024-04-10', 'Delivered'),
(1004, 3, '2024-04-12', 'Cancelled'),
(1005, 4, '2024-04-15', 'Delivered'),
(1006, 5, '2024-05-02', 'Delivered'),
(1007, 2, '2024-05-05', 'Delivered'),
(1008, 6, '2024-05-10', 'Pending'),
(1009, 7, '2024-05-14', 'Delivered'),
(1010, 3, '2024-05-20', 'Delivered'),
(1011, 8, '2024-05-22', 'Delivered'),
(1012, 1, '2024-05-25', 'Delivered');
INSERT INTO order_items VALUES
(1, 1001, 101, 2, 599.00),
(2, 1001, 104, 1, 249.00),
(3, 1002, 102, 1, 1299.00),
(4, 1002, 103, 2, 399.00),
(5, 1003, 106, 1, 1799.00),
(6, 1004, 105, 1, 899.00),
(7, 1005, 105, 2, 899.00),
(8, 1005, 104, 2, 249.00),
(9, 1006, 101, 1, 599.00),
(10, 1006, 103, 3, 399.00),
(11, 1007, 102, 1, 1299.00),
(12, 1007, 106, 1, 1799.00),
(13, 1008, 101, 2, 599.00),
(14, 1009, 103, 1, 399.00),
(15, 1009, 104, 4, 249.00),
(16, 1010, 106, 2, 1799.00),
(17, 1011, 105, 1, 899.00),
(18, 1011, 103, 2, 399.00),
(19, 1012, 101, 1, 599.00),
(20, 1012, 102, 1, 1299.00);