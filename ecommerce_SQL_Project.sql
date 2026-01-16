CREATE DATABASE ecommerce_db;

USE ecommerce_db;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(50),
    email VARCHAR(50),
    phone VARCHAR(15),
    city VARCHAR(30)
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    category VARCHAR(30),
    price DECIMAL(10,2),
    stock INT
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(10,2),
    payment_method VARCHAR(20),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    price DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO customers VALUES
(1,'Ravi','ravi@gmail.com','9000000001','Hyderabad'),
(2,'Anita','anita@gmail.com','9000000002','Chennai'),
(3,'Rahul','rahul@gmail.com','9000000003','Bangalore'),
(4,'Priya','priya@gmail.com','9000000004','Pune'),
(5,'Kiran','kiran@gmail.com','9000000005','Mumbai'),
(6,'Sneha','sneha@gmail.com','9000000006','Delhi'),
(7,'Arjun','arjun@gmail.com','9000000007','Kolkata'),
(8,'Neha','neha@gmail.com','9000000008','Jaipur'),
(9,'Vikram','vikram@gmail.com','9000000009','Ahmedabad'),
(10,'Pooja','pooja@gmail.com','9000000010','Indore');

INSERT INTO products VALUES
(101,'Laptop','Electronics',55000,20),
(102,'Mobile','Electronics',25000,30),
(103,'Headphones','Accessories',2000,50),
(104,'Keyboard','Accessories',1500,40),
(105,'Mouse','Accessories',800,60),
(106,'Monitor','Electronics',12000,15),
(107,'Tablet','Electronics',30000,10),
(108,'Power Bank','Accessories',1800,25),
(109,'Smart Watch','Electronics',7000,18),
(110,'USB Cable','Accessories',400,100);

INSERT INTO orders VALUES
(1001,1,'2024-01-01',57000,'Card'),
(1002,2,'2024-01-02',25000,'UPI'),
(1003,3,'2024-01-03',14000,'Cash'),
(1004,4,'2024-01-04',55000,'Card'),
(1005,5,'2024-01-05',27000,'UPI'),
(1006,6,'2024-01-06',30000,'Card'),
(1007,7,'2024-01-07',2000,'Cash'),
(1008,8,'2024-01-08',1800,'UPI'),
(1009,9,'2024-01-09',7000,'Card'),
(1010,10,'2024-01-10',12000,'UPI');

INSERT INTO order_items VALUES
(1,1001,101,1,55000),
(2,1001,103,1,2000),
(3,1002,102,1,25000),
(4,1003,106,1,12000),
(5,1003,104,1,1500),
(6,1004,101,1,55000),
(7,1005,107,1,30000),
(8,1006,107,1,30000),
(9,1007,103,1,2000),
(10,1008,108,1,1800);

SELECT* FROM customers;

SELECT* FROM products;

SELECT* FROM orders;

SELECT *
FROM customers
WHERE name LIKE '%ra%';

SELECT p.product_name, SUM(oi.quantity) AS total_sold
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.product_name;

SELECT * FROM orders
WHERE order_date BETWEEN '2024-01-01' AND '2024-01-31';

SELECT c.name, COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.name;