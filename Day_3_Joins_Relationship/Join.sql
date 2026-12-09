create table Customers (customer_id INT PRIMARY KEY, name VARCHAR(50) NOT NULL, city VARCHAR(20));
create table Orders (order_id INT PRIMARY KEY, customer_id INT, amount DECIMAL(10,2), FOREIGN KEY (customer_id) REFERENCES customers(customer_id));

INSERT INTO customers (customer_id, name, city)
VALUES
(1, 'Rahul', 'Delhi'),
(2, 'Aman', 'Mumbai'),
(3, 'Priya', 'Noida'),
(4, 'Neha', 'Pune');

INSERT INTO orders (order_id, customer_id, amount)
VALUES
(101, 1, 2000),
(102, 2, 3000),
(103, 1, 1500),
(104, 3, 4000);

SELECT * FROM customers;

SELECT * FROM orders;

-- INNER JOIN
-- Find customers who have placed orders.
select Customers.name, orders.order_id, orders.amount
from customers inner join orders on Customers.customer_id=orders.customer_id;

-- LEFT JOIN
-- Find all customers, including those who haven't placed orders.
select Customers.name, orders.order_id, orders.amount
from customers left join orders on Customers.customer_id=orders.customer_id;

-- Customers who never placed an order.
select c.*
from customers c left join orders o on c.customer_id=o.customer_id where o.order_id IS NULL; 

-- RIGHT JOIN
select c.name ,o.order_id, o.amount
from customers c right join orders o on c.customer_id=o.customer_id;

-- FULL OUTER JOIN
SELECT c.name, o.order_id, o.amount
FROM customers c FULL OUTER JOIN orders o ON c.customer_id = o.customer_id;

-- SELF JOIN
-- find customers who live in the same city.
insert into customers values (5, 'Ravi', 'Delhi');
select c.name, d.name, c.city
from customers c join customers d on c.city=d.city and c.customer_id<d.customer_id;