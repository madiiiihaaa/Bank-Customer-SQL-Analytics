CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    gender VARCHAR(10),
    age INT,
    city VARCHAR(50),
    account_type VARCHAR(20),
    balance DECIMAL(12,2),
    loan_status VARCHAR(20),
    branch_id INT
);

CREATE TABLE branches (
    branch_id INT PRIMARY KEY,
    branch_name VARCHAR(50),
    state VARCHAR(30)
);

INSERT INTO branches VALUES
(101,'Hyderabad Central','Telangana'),
(102,'Banjara Hills','Telangana'),
(103,'Secunderabad','Telangana'),
(104,'Madhapur','Telangana');

INSERT INTO customers VALUES
(1,'Amit','Male',28,'Hyderabad','Savings',45000,'No',101),
(2,'Sneha','Female',35,'Hyderabad','Current',98000,'Yes',101),
(3,'Rahul','Male',42,'Warangal','Savings',120000,'Yes',102),
(4,'Priya','Female',30,'Karimnagar','Savings',67000,'No',103),
(5,'Kiran','Male',45,'Hyderabad','Current',250000,'Yes',104),
(6,'Anjali','Female',24,'Nizamabad','Savings',38000,'No',102),
(7,'Rohit','Male',39,'Hyderabad','Savings',175000,'Yes',104),
(8,'Divya','Female',27,'Warangal','Current',86000,'No',103),
(9,'Arjun','Male',33,'Khammam','Savings',54000,'No',101),
(10,'Meena','Female',41,'Hyderabad','Current',150000,'Yes',102);
#Insertion
-- 1. Display all customers
SELECT * FROM customers;

-- 2. Total customers
SELECT COUNT(*) AS total_customers
FROM customers;

-- 3. Total balance
SELECT SUM(balance) AS total_balance
FROM customers;

-- 4. Average balance
SELECT ROUND(AVG(balance),2) AS average_balance
FROM customers;

-- 5. Highest balance
SELECT customer_name,balance
FROM customers
ORDER BY balance DESC
LIMIT 1;

-- 6. Lowest balance
SELECT customer_name,balance
FROM customers
ORDER BY balance ASC
LIMIT 1;

-- 7. Customers having loan
SELECT customer_name,loan_status
FROM customers
WHERE loan_status='Yes';

-- 8. Customers older than 35
SELECT customer_name,age
FROM customers
WHERE age>35;

-- 9. Customers from Hyderabad
SELECT *
FROM customers
WHERE city='Hyderabad';

-- 10. Gender Distribution
SELECT gender,COUNT(*) AS total
FROM customers
GROUP BY gender;

-- 11. Branch-wise customers
SELECT branch_id,COUNT(*) AS total_customers
FROM customers
GROUP BY branch_id;

-- 12. Average balance by city
SELECT city,ROUND(AVG(balance),2) AS avg_balance
FROM customers
GROUP BY city;

-- 13. Account type analysis
SELECT account_type,COUNT(*) AS total_accounts
FROM customers
GROUP BY account_type;

-- 14. Customers having balance above average
SELECT customer_name,balance
FROM customers
WHERE balance>(
SELECT AVG(balance)
FROM customers);

-- 15. Join customers with branches
SELECT
c.customer_name,
b.branch_name,
b.state,
c.balance
FROM customers c
INNER JOIN branches b
ON c.branch_id=b.branch_id;

-- 16. Branch performance
SELECT
b.branch_name,
COUNT(c.customer_id) AS customers,
SUM(c.balance) AS total_balance
FROM branches b
LEFT JOIN customers c
ON b.branch_id=c.branch_id
GROUP BY b.branch_name;

-- 17. High Value Customers
SELECT
customer_name,
balance,
CASE
WHEN balance>=150000 THEN 'Premium'
WHEN balance>=80000 THEN 'Gold'
ELSE 'Regular'
END AS customer_category
FROM customers;

-- 18. Branches having more than 2 customers
SELECT
branch_id,
COUNT(*) AS total_customers
FROM customers
GROUP BY branch_id
HAVING COUNT(*)>2;

-- 19. Distinct Cities
SELECT DISTINCT city
FROM customers;

-- 20. Top 3 balances
SELECT customer_name,balance
FROM customers
ORDER BY balance DESC
LIMIT 3;