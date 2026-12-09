create table join_customers (customer_id SERIAL PRIMARY KEY, name VARCHAR(100), city VARCHAR(50

create table join_orders (order_id serial primary key, customer_id int references join_customers(customer_id), 
amount DECIMAL(10,2), order_status varchar(30));

INSERT INTO join_customers (name, city)
VALUES
('Rahul', 'Delhi'),
('Aman', 'Mumbai'),
('Priya', 'Noida'),
('Neha', 'Pune'),
('Karan', 'Delhi'),
('Simran', 'Jaipur');

INSERT INTO join_orders
(customer_id, amount, order_status)
VALUES
(1, 2000, 'Completed'),
(2, 3000, 'Pending'),
(1, 1500, 'Completed'),
(3, 4000, 'Cancelled'),
(2, 2500, 'Completed'),
(5, 3500, 'Pending');

SELECT * FROM join_customers;

SELECT * FROM join_orders;

-- Find customers who never placed orders.
SELECT c.*
FROM join_customers c LEFT JOIN join_orders o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

-- Find total spending by each customer.
select c.name, coalesce(sum(o.amount),0) as total_spending
from join_customers c left join join_orders o on c.customer_id = o.customer_id group by c.customer_id;

-- Find customers who have placed more than one order.

select c.name
from join_customers c inner join join_orders o on c.customer_id = o.customer_id
group by o.customer_id,c.name having count(o.customer_id)>1;

