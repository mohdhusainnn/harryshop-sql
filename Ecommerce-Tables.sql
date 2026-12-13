DROP DATABASE IF EXISTS harryshop;

-- 1.Create Database
CREATE DATABASE harryshop;
Use harryshop;

-- 2.Database Schema

-- A.Customer Table:
CREATE TABLE customers (
	customer_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    email VARCHAR(150),
    city VARCHAR(50),
    signup_date DATE
);
-- B.Products Table:
CREATE TABLE products (
	product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2),
    stock INT
);
-- C.Orders Table:
CREATE TABLE orders (
	order_id INT PRIMARY KEY AUTO_INCREMENT,
	customer_id INT,
    order_date DATE,
    order_status VARCHAR(30),
    FOREIGN KEY(customer_id) REFERENCES customers(customer_id)
);
-- D.Order Items Table:
CREATE TABLE order_items (
	order_item_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id INT,
    quantity INT,
    FOREIGN KEY(order_id) REFERENCES orders(order_id),
    FOREIGN KEY(product_id) REFERENCES products(product_id)
);
-- E.Payments Table:
CREATE TABLE payments (
	payment_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    payment_mode VARCHAR(30),
    amount DECIMAL(10,2),
    payment_date DATE,
    FOREIGN KEY(order_id) REFERENCES orders(order_id)
);





