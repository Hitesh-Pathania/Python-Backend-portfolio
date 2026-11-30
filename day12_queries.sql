create table orders(
order_int int primary key,
customer_name varchar(100),
product varchar(100),
amount numeric(10,2),
order_date date,
status varchar(20)
);

INSERT INTO orders VALUES
(1, 'Hitesh', 'Laptop', 1200.00, '2026-11-28', 'delivered'),
(2, 'Rithik', 'Mouse', 25.50, '2026-11-27', 'shipped'),
(3, 'Shivali', 'Keyboard', 75.00, '2026-11-26', 'pending'),
(4, 'Hitesh', 'Monitor', 250.00, '2026-11-25', 'delivered'),
(5, 'Rithik', 'Laptop', 1150.00, '2026-11-24', 'cancelled'),
(6, 'Shivali', 'Mouse', 30.00, '2026-11-23', 'delivered'),
(7, 'Hitesh', 'Headphones', 150.00, '2026-11-22', 'shipped'),
(8, 'Rithik', 'Monitor', 300.00, '2026-11-21', 'delivered'),
(9, 'Shivali', 'Laptop', 999.99, '2026-11-20', 'pending'),
(10, 'Hitesh', 'Mouse', 20.00, '2026-11-19', 'delivered'),
(11, 'Rithik', 'Keyboard', 85.00, '2026-11-18', 'shipped'),
(12, 'Shivali', 'Headphones', 199.99, '2026-11-17', 'delivered');

select * from orders;

select * from orders
where amount >= 100;

select * from orders
where amount >= 100
order by order_date desc
limit 5;

select customer_name, amount from orders
where amount > 200;

select * from orders
where customer_name = 'Hitesh';

select * from orders
where customer_name = 'Hitesh' and amount > 100;

select * from orders
where status = 'pending';

select * from orders
where status = 'delivered'
order by order_date;

select * from orders
where amount < 50;

select * from orders
where product = 'Mouse';

select * from orders
where product = 'Laptop'
order by amount desc;

select * from orders
where status = 'cancelled';

select * from orders
where amount  between 50 and 300;

select * from orders
order by amount desc
limit 3;

select * from orders
where order_date >= '2026-11-22'
order by order_date desc;