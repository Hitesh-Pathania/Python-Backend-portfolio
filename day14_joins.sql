create table customers(
customer_id serial primary key,
customer_name varchar(100) unique,
city varchar(100)
);

insert into customers (customer_name, city) values
('Hitesh', 'Toronto'),
('Rithik', 'Belleville'),
('Shivali', 'Ottawa'),
('Noah', 'Montreal');

create table products ( 
product_id serial primary key,
product_name varchar(100) unique,
category varchar(50)
);

insert into products (product_name, category) values
  ('Laptop', 'Electronics'),
  ('Monitor', 'Electronics'),
  ('Mouse', 'Accessories'),
  ('Keyboard', 'Accessories'),
  ('Headphones', 'Accessories'),
  ('Webcam', 'Accessories');

create table orders_new (
order_int int primary key,
customer_id int references customers(customer_id),
product_id int references products(product_id),
amount numeric(10,2),
order_date date,
status varchar(20)
);

insert into orders_new (order_int, customer_id, product_id, amount, order_date, status)
select o.order_int, c.customer_id, p.product_id, o.amount, o.order_date, o.status
from orders o
join customers c on c.customer_name = o.customer_name
join products p on p.product_name = o.product;

select count(*), sum(amount) from orders_new;
select * from orders_new order by order_int;

alter table orders rename to orders_flat;
alter table orders_new rename to orders;

select o.order_int, c.customer_name, o.amount, order_date from orders o
join customers c on c.customer_id = o.customer_id
order by o.order_int;

select o.order_int, p.product_name, o.amount, o.order_date
from orders o
join products p on p.product_id = o.product_id
order by o.order_int;

select c.customer_name, coalesce(sum(o.amount), 0) as total_spent
from customers c
left join orders o on o.customer_id = c.customer_id
group by c.customer_name
order by total_spent desc;

select c.customer_name, p.product_name, o.amount, o.order_date
from orders o
join customers c on c.customer_id = o.customer_id
join products p on p.product_id = o.product_id
order by order_date;

select c.customer_name, count(o.order_int) as order_count
from customers c
left join orders o on o.customer_id = c.customer_id
group by c.customer_name
order by c.customer_name;

select p.product_name, count(o.order_int) as order_count
from products p
left join orders o on o.product_id = p.product_id
group by p.product_name
order by order_count desc;

select c.customer_name
from customers c
left join orders o on o.customer_id = c.customer_id
where o.order_int is null;

select p.product_name
from products p
left join orders o on o.product_id =  p.product_id
where o.order_int is null;

select c.customer_name, p.product_name, o.amount, o.order_date
from orders o
join customers c on c.customer_id = o.customer_id
join products p on p.product_id = o.product_id
where o.amount >100
order by o.order_date desc;