
INSERT INTO customers VALUES
(1, 'Bhavana', 32, 'Dallas'),
(2, 'Akhila', 28, 'Austin'),
(3, 'Teju', 45, 'Houston'),
(4, 'Manasa', 38, 'Chicago'),
(5, 'Vinni', 25, 'Dallas'),
(6, 'Sowmya', 35, NULL);


#Display all records from the customers table
SELECT * FROM customers;

#Display only customer name and city
SELECT customer_name, city
FROM customers;

CREATE TABLE transactions (
    transaction_id INT PRIMARY KEY,
    customer_id INT,
    transaction_type VARCHAR(20),
    amount DECIMAL(10,2)
);

INSERT INTO transactions VALUES
(101, 1, 'CREDIT', 12000),
(102, 2, 'DEBIT', 6000),
(103, 3, 'CREDIT', 18000),
(104, 4, 'DEBIT', 4000),
(105, 5, 'CREDIT', 9000),
(106, 6, 'DEBIT', 15000);

#Display all records from the transactions table
SELECT * FROM transactions;

#Display all unique cities
SELECT DISTINCT city
FROM customers;

#Display all unique transaction types
SELECT DISTINCT transaction_type
FROM transactions;

#Find all customers from Dallas
SELECT *
FROM customers
WHERE city = 'Dallas';

#Find all customers older than 35
SELECT *
FROM customers
WHERE age > 35;

#Find all transactions above 10000
SELECT *
FROM transactions
WHERE amount > 10000;

#Find customers from Austin whose age is greater than 30
SELECT *
FROM customers
WHERE city = 'Austin'
AND age > 30;

#Find debit transactions greater than 5000
SELECT *
FROM transactions
WHERE transaction_type = 'DEBIT'
AND amount > 5000;

#Find customers from Dallas or Houston
SELECT *
FROM customers
WHERE city = 'Dallas'
OR city = 'Houston';

#Find transactions that are either CREDIT or DEBIT
SELECT *
FROM transactions
WHERE transaction_type IN ('CREDIT','DEBIT');
#Find customers from Dallas, Austin, and Chicago
SELECT *
FROM customers
WHERE city IN ('Dallas','Austin','Chicago');
#Find customers whose age is either 25, 35, or 45
SELECT *
FROM customers
WHERE age IN (25,35,45);
#Find transactions between 5000 and 15000
SELECT *
FROM transactions
WHERE amount BETWEEN 5000 AND 15000;
#Find customers aged between 30 and 40
SELECT *
FROM customers
WHERE age BETWEEN 30 AND 40;
#Find customers whose names start with 'J'
SELECT *
FROM customers
WHERE customer_name LIKE 'J%';
#Find customers whose names end with 'a'
SELECT *
FROM customers
WHERE customer_name LIKE '%a';
#Find customers whose names contain the letter 'a'
SELECT *
FROM customers
WHERE customer_name LIKE '%a%';
#Find customers whose city is missing
SELECT *
FROM customers
WHERE city IS NULL;

#Display customers ordered by age in ascending order
SELECT *
FROM customers
ORDER BY age ASC;

#Display customers ordered by age in descending order
SELECT *
FROM customers
ORDER BY age DESC;
#Display transactions ordered by amount from highest to lowest
SELECT *
FROM transactions
ORDER BY amount DESC;

#Aggregate Functions
#Total number of customers
SELECT COUNT(*) AS total_customers
FROM customers;
#Total transaction amount
SELECT SUM(amount) AS total_transaction_amount
FROM transactions;
#Average transaction amount
SELECT AVG(amount) AS average_transaction_amount
FROM transactions;
#Highest transaction amount
SELECT MAX(amount) AS highest_transaction_amount
FROM transactions;
#Lowest transaction amount
SELECT MIN(amount) AS lowest_transaction_amount
FROM transactions;

#Count customers by city
SELECT city, COUNT(*) AS customer_count
FROM customers
GROUP BY city;
#Count transactions by transaction type
SELECT transaction_type, COUNT(*) AS transaction_count
FROM transactions
GROUP BY transaction_type;
#Calculate total transaction amount by customer
SELECT customer_id, SUM(amount) AS total_amount
FROM transactions
GROUP BY customer_id;
#Calculate average transaction amount by transaction type
SELECT transaction_type, AVG(amount) AS average_amount
FROM transactions
GROUP BY transaction_type;
#Find the highest transaction amount for each transaction type
SELECT transaction_type, MAX(amount) AS highest_amount
FROM transactions
GROUP BY transaction_type;
