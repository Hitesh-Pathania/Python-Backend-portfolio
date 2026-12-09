select count(*), sum(amount) 
from orders;

Select * from orders;

update orders
set status = 'shipped'
where order_int = 1;

update orders
set status = 'pending'
where order_int = 1;

insert into orders (order_int, customer_id, product_id, amount, order_date, status) values (
13,
(select customer_id from customers where customer_name = 'Noah'),
(select product_id from products where product_name = 'Webcam'),
89.99,
'2026-12-09',
'pending'
)


DELETE FROM orders WHERE order_int = 13

Insert into customers(customer_id, customer_name, city) values(
999, 'User', 'City')

insert into orders (order_int, customer_id, product_id, amount, order_date, status) values (
13,
(select customer_id from customers where customer_name = 'Noah'),
(select product_id from products where product_name = 'Webcam'),
-50,
'2026-12-09',
'pending'
)

DELETE FROM orders WHERE order_int = 13;

EXPLAIN SELECT * FROM orders WHERE customer_id = 1;

CREATE INDEX idx_orders_customer_id ON orders(customer_id);

EXPLAIN SELECT * FROM orders WHERE customer_id = 1;

select customer_id, order_int, amount, row_number() over(partition by customer_id order by amount desc) as row_num
from orders order by customer_id, amount desc;

select customer_id, order_int, amount, rank() over(partition by customer_id order by amount desc) as ranks
from orders order by customer_id, amount desc;