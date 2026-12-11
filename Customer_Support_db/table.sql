create table customers (customer_id serial primary key,name varchar(50), 
email varchar(50) unique, city varchar(50));

create table categories (category_id serial primary key, category_name varchar(50) not null);

create table support_agents (agent_id serial primary key, agent_name varchar(50) not null, experience int);

create table tickets (ticket_id serial primary key, 
customer_id int references customers(customer_id), 
category_id int references categories(category_id),
agent_id int references support_agents(agent_id),
subject varchar(200),
status varchar(20) check (status in ('Open', 'In Progress', 'Resolved'))
)

alter table tickets add column created_at timestamp default current_timestamp;