DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;


CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    city VARCHAR(50),
    age INT
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2),
    stock INT
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    quantity INT,
    total_amount DECIMAL(10,2),
    order_date DATE
);

INSERT INTO customers VALUES
(1,'Ravi','Dallas',28),
(2,'Anu','Austin',34),
(3,'Kiran','Houston',31),
(4,'John','Dallas',40),
(5,'Meena','Chicago',25),
(6,'Jay','Austin',36),
(7,'Sita','Dallas',29),
(8,'Raj','Boston',45),
(9,'Jaya','Houston',32),
(10,'Vikram','Chicago',38),
(11,'Neha','Dallas',27),
(12,'Amit','Austin',41),
(13,'Jatin','Boston',30),
(14,'Priya','Houston',35),
(15,'Arun','Chicago',33);

INSERT INTO products VALUES
(101,'Laptop','Electronics',800,15),
(102,'Mobile','Electronics',600,25),
(103,'TV','Electronics',900,10),
(104,'Headphones','Electronics',120,50),
(105,'Chair','Furniture',150,30),
(106,'Table','Furniture',300,18),
(107,'Sofa','Furniture',700,8),
(108,'Bed','Furniture',650,12),
(109,'Rice','Grocery',25,100),
(110,'Oil','Grocery',40,80),
(111,'Sugar','Grocery',20,90),
(112,'Milk','Grocery',15,60),
(113,'Shirt','Fashion',35,45),
(114,'Jeans','Fashion',60,35),
(115,'Shoes','Fashion',90,20),
(116,'Watch','Fashion',200,15),
(117,'AC','Electronics',1000,7),
(118,'Fan','Electronics',80,40),
(119,'Books','Stationery',30,70),
(120,'Pen','Stationery',5,200);

INSERT INTO orders VALUES
(1,1,101,1,800,'2026-01-05'),
(2,2,102,2,1200,'2026-01-06'),
(3,3,109,10,250,'2026-01-07'),
(4,4,103,1,900,'2026-01-08'),
(5,5,113,3,105,'2026-01-09'),
(6,6,117,1,1000,'2026-01-10'),
(7,7,105,2,300,'2026-01-11'),
(8,8,107,1,700,'2026-01-12'),
(9,9,110,5,200,'2026-01-13'),
(10,10,114,2,120,'2026-01-14'),
(11,11,102,1,600,'2026-01-15'),
(12,12,108,1,650,'2026-01-16'),
(13,13,115,2,180,'2026-01-17'),
(14,14,104,3,360,'2026-01-18'),
(15,15,116,1,200,'2026-01-19'),
(16,1,117,1,1000,'2026-01-20'),
(17,2,101,1,800,'2026-01-21'),
(18,3,106,2,600,'2026-01-22'),
(19,4,108,2,1300,'2026-01-23'),
(20,5,109,20,500,'2026-01-24'),
(21,6,103,1,900,'2026-01-25'),
(22,7,118,4,320,'2026-01-26'),
(23,8,102,1,600,'2026-01-27'),
(24,9,111,10,200,'2026-01-28'),
(25,10,112,12,180,'2026-01-29'),
(26,11,101,2,1600,'2026-01-30'),
(27,12,107,1,700,'2026-02-01'),
(28,13,113,4,140,'2026-02-02'),
(29,14,115,1,90,'2026-02-03'),
(30,15,117,1,1000,'2026-02-04'),
(31,1,103,1,900,'2026-02-05'),
(32,2,104,2,240,'2026-02-06'),
(33,3,105,1,150,'2026-02-07'),
(34,4,102,2,1200,'2026-02-08'),
(35,5,106,1,300,'2026-02-09'),
(36,6,108,1,650,'2026-02-10'),
(37,7,114,3,180,'2026-02-11'),
(38,8,116,2,400,'2026-02-12'),
(39,9,117,1,1000,'2026-02-13'),
(40,10,101,1,800,'2026-02-14');

-- 1
SELECT * FROM customers;

-- 2
SELECT * FROM products;

-- 3
SELECT * FROM orders;

-- 4
SELECT customer_name, city FROM customers;

-- 5
SELECT product_name, price FROM products;

-- 6
SELECT DISTINCT city FROM customers;

-- 7
SELECT DISTINCT category FROM products;

-- 8
SELECT * FROM customers WHERE city = 'Dallas';

-- 9
SELECT * FROM customers WHERE age > 30;

-- 10
SELECT * FROM products WHERE price > 500;

-- 11
SELECT * FROM products WHERE stock < 20;

-- 12
SELECT * FROM orders WHERE total_amount > 1000;

-- 13
SELECT * FROM customers WHERE city = 'Dallas' AND age > 30;

-- 14
SELECT * FROM customers WHERE city IN ('Dallas','Austin');

-- 15
SELECT * FROM products WHERE category = 'Electronics';

-- 16
SELECT * FROM orders 
WHERE order_date BETWEEN '2026-01-10' AND '2026-02-10';

-- 17
SELECT * FROM customers WHERE customer_name LIKE 'J%';

-- 18
SELECT * FROM customers ORDER BY age;

-- 19
SELECT * FROM products ORDER BY price;

-- 20
SELECT * FROM orders ORDER BY total_amount;

-- 21
SELECT * FROM products ORDER BY price DESC LIMIT 5;

-- 22
SELECT * FROM orders ORDER BY total_amount DESC LIMIT 5;

-- 23
SELECT COUNT(*) AS total_customers FROM customers;

-- 24
SELECT COUNT(*) AS total_products FROM products;

-- 25
SELECT COUNT(*) AS total_orders FROM orders;

-- 26
SELECT SUM(total_amount) AS total_sales FROM orders;

-- 27
SELECT AVG(total_amount) AS avg_order_value FROM orders;

-- 28
SELECT MAX(total_amount) AS max_order_amount FROM orders;

-- 29
SELECT MIN(total_amount) AS min_order_amount FROM orders;

-- 30
SELECT AVG(price) AS avg_product_price FROM products;

-- 31
SELECT city, COUNT(*) AS customer_count
FROM customers
GROUP BY city;

-- 32
SELECT category, COUNT(*) AS product_count
FROM products
GROUP BY category;

-- 33
SELECT customer_id, SUM(total_amount) AS total_sales
FROM orders
GROUP BY customer_id;

-- 34
SELECT product_id, SUM(total_amount) AS total_sales
FROM orders
GROUP BY product_id;

-- 35
SELECT p.category, SUM(o.total_amount) AS total_sales
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.category;

-- 36
SELECT c.city, AVG(o.total_amount) AS avg_order_value
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.city;

-- 37
SELECT c.city, MAX(o.total_amount) AS max_order_amount
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.city;

-- 38
SELECT p.product_name, SUM(o.quantity) AS total_quantity_sold
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.product_name;

-- 39
SELECT c.customer_name, o.total_amount
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id;

-- 40
SELECT c.customer_name, p.product_name
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN products p ON o.product_id = p.product_id;

-- 41
SELECT c.customer_name, p.product_name, o.quantity, o.total_amount
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN products p ON o.product_id = p.product_id;

-- 42
SELECT c.customer_name, c.city, p.product_name, p.category, o.total_amount
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN products p ON o.product_id = p.product_id;

-- 43
SELECT 
    o.order_id,
    c.customer_name,
    c.city,
    c.age,
    p.product_name,
    p.category,
    p.price,
    o.quantity,
    o.total_amount,
    o.order_date
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN products p ON o.product_id = p.product_id;

-- 44
SELECT c.customer_name, SUM(o.total_amount) AS total_spending
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.customer_name
ORDER BY total_spending DESC
LIMIT 5;

-- 45
SELECT p.product_name, SUM(o.quantity) AS total_sold
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_sold DESC
LIMIT 5;

-- 46
SELECT c.city, SUM(o.total_amount) AS revenue
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.city;

-- 47
SELECT p.category, SUM(o.total_amount) AS revenue
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.category;

-- 48
SELECT c.customer_name, o.total_amount
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
ORDER BY o.total_amount DESC
LIMIT 1;

-- 49
SELECT c.customer_name, COUNT(o.order_id) AS order_count
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.customer_name
HAVING COUNT(o.order_id) > 1;

-- 50
SELECT p.*
FROM products p
LEFT JOIN orders o ON p.product_id = o.product_id
WHERE o.product_id IS NULL;

-- 51
SELECT p.category, SUM(o.total_amount) AS sales
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.category
HAVING SUM(o.total_amount) > 10000;

-- 52
SELECT c.city, SUM(o.total_amount) AS sales
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.city
HAVING SUM(o.total_amount) > 20000;
