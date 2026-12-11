insert into customers (name, email, city) values 
('Rahul Sharma', 'rahul@gmail.com', 'Delhi'),
('Aman Verma', 'aman@gmail.com', 'Mumbai'),
('Priya Singh', 'priya@gmail.com', 'Lucknow'),
('Neha Gupta', 'neha@gmail.com', 'Noida'),
('Rohit Kumar', 'rohit@gmail.com', 'Patna'),
('Anjali Singh', 'anjali@gmail.com', 'Jaipur'),
('Vikas Yadav', 'vikas@gmail.com', 'Agra'),
('Sneha Mishra', 'sneha@gmail.com', 'Varanasi');

insert into categories (category_name) values
('Technical Support'),
('Billing'),
('Account Issue'),
('Payment Issue'),
('Product Issue');

insert into support_agents (agent_name, experience) values
('Amit', 5),
('Riya', 3),
('Karan', 4),
('Simran', 2);

insert into tickets (customer_id, category_id, agent_id,
 subject, status, created_at) values
(1, 1, 1, 'Login issue', 'Resolved',
 '2026-01-05 10:00'),

(1, 2, 2, 'Payment failed', 'Resolved',
 '2026-01-07 11:00'),

(1, 3, 1, 'Account locked', 'Open',
 '2026-02-01 09:00'),

(2, 1, 3, 'Website error', 'Resolved',
 '2026-01-10 10:00'),

(2, 4, 1, 'Refund issue', 'Resolved',
 '2026-02-05 12:00'),

(3, 2, 2, 'Incorrect bill', 'Open',
 '2026-02-10 13:00'),
 
(3, 1, 3, 'App crashing', 'Resolved',
 '2026-03-01 10:00'),

(3, 5, 4, 'Product defect', 'Resolved',
 '2026-03-05 11:00'),

(4, 3, 1, 'Password reset', 'Resolved',
 '2026-03-10 09:00'),

(4, 1, 3, 'Technical error', 'In Progress',
 '2026-04-01 10:00'),

(5, 4, 2, 'UPI transaction issue', 'Resolved',
 '2026-04-05 11:00'),

(5, 2, 2, 'Billing query', 'Resolved',
 '2026-04-08 10:00'),

(5, 1, 1, 'Server issue', 'Resolved',
 '2026-05-01 10:00'),

(6, 5, 4, 'Product not working', 'Open',
 '2026-05-05 12:00'),

(6, 1, 3, 'Installation issue', 'Resolved',
 '2026-05-10 10:00'),

(7, 4, 1, 'Payment pending', 'Resolved',
 '2026-06-01 10:00'),

(7, 3, 2, 'Account verification', 'Open',
 '2026-06-05 10:00');

