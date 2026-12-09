-- Day 01: SQL Basics

CREATE TABLE humans (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    age INT
);

INSERT INTO humans (name, age)
VALUES
('Rahul', 22),
('Aman', 23),
('Priya', 21);

SELECT * FROM humans;