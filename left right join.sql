
create table users(
id serial primary key,
username varchar(255) not null 
);

DROP TABLE IF EXISTS orders;

CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    product VARCHAR(255) NOT NULL,
    user_id INT REFERENCES users(id) ON DELETE CASCADE
);


INSERT INTO users (username)
VALUES
('rahim'),
('karim'),
('hasan'),
('arif'),
('sabbir'),
('tanvir'),
('rakib'),
('fahim'),
('sakib'),
('shakil');



INSERT INTO orders (product, user_id)
VALUES
('Laptop', 1),
('Mobile', 2),
('Keyboard', 1),
('Mouse', 3),
('Monitor', 4),
('Headphone', 2),
('Smart Watch', 5),
('Tablet', 6),
('Printer', 3),
('Webcam', 7),
('Gaming Chair', 8),
('USB Hub', 9),
('SSD', 10),
('RAM', 1),
('Router', 4);


select * from users 
select * from orders

--Inner Join
select * from users

inner join orders on orders.user_id = users.id

-- Left Join books
select * from users
left join orders on orders.user_id = users.id;

-- right Join
select * from users
right join orders on orders.user_id = users.id;

SELECT
    users.id,
    users.username,
    orders.product
FROM users
LEFT JOIN orders
ON users.id = orders.user_id;


SELECT
    users.id,
    users.username,
    orders.product
FROM users
right JOIN orders
ON users.id = orders.user_id;


SELECT *
FROM users
INNER JOIN orders
ON users.id = orders.user_id;


SELECT *
FROM users
LEFT JOIN orders
ON users.id = orders.user_id;

SELECT *
FROM users
LEFT JOIN orders
ON users.id = orders.user_id
WHERE orders.id IS NULL;



SELECT *
FROM users
RIGHT JOIN orders
ON users.id = orders.user_id;

-- Cross Join
select * from users
cross join orders

select * from orders
cross join users

-- Natearl Join
select * from users
natural join orders






