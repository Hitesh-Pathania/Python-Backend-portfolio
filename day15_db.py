import psycopg
import getpass

password = getpass.getpass("PostgreSQL password: ")

con = psycopg.connect(
    dbname = "shop_db",
    user = "postgres",
    password = password,
    host = "localhost"
)

cur = con.cursor()

cur.execute("select count(*) from orders")
print(cur.fetchone())
print()

cur.execute("""
Select c.customer_name, o.amount, o.order_date
from orders o
join customers c on c.customer_id = o.customer_id
order by o.order_int""")

rows = cur.fetchall()

for row in rows:
    print(row)

print()


cur.execute("""
select p.product_name, o.amount, o.order_date
from orders o
join products p on p.product_id = o.product_id
order by o.order_int""")

rows = cur.fetchall()

for row in rows:
    print(row)

print()

name = input("Customer name: ")
cur.execute("""
select c.customer_name, o.amount, o.order_date
from orders o
join customers c on c.customer_id = o.customer_id
where c.customer_name = %s
order by o.order_int
""", (name,))

for row in cur.fetchall():
    print(row)

print()

cur.execute("""
select c.customer_name, coalesce(sum(o.amount),0) as total
from customers c
left join orders o on c.customer_id = o.customer_id
group by c.customer_name""")

for row in cur.fetchall():
    print(row)

print()

cur.execute("""
insert into orders (order_int, customer_id, product_id, amount, order_date, status) 
values (
    13,
    (select customer_id from customers where customer_name = 'Noah'),
    (select product_id from products where product_name = 'Webcam'),
    49.99, 
    '2026-12-07', 
    'pending')""")

#con.commit()

cur.execute("""
    select c.customer_name, count(o.order_int) from customers c
    left join orders o ON o.customer_id = c.customer_id
    group by c.customer_name 
    order by c.customer_name
""")
for row in cur.fetchall():
    print(row)

print()

cur.execute("""
    delete from orders
    where customer_id = (select customer_id from customers where customer_name = 'Noah')
    and product_id = (select product_id from products where product_name = 'Webcam')
    and amount = %s and order_date = %s
    """, (49.99, '2026-12-07'))

con.commit()

cur.execute("select count(*) FROM orders")
print(cur.fetchall())

cur.close()
con.close()

