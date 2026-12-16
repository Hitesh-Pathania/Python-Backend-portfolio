import requests
import getpass
import psycopg

URL = "https://jsonplaceholder.typicode.com/posts"

response = requests.get(URL)
print(response.status_code)

if response.status_code == 200:
    posts = response.json()
else:
    print("Request failed")
    posts = []

first_posts = posts[:5]

for post in first_posts:
    print(post["title"])


password = getpass.getpass("Postgres password: ")
con = psycopg.connect(
    dbname="shop_db", user="postgres",
    password=password, host="localhost", port=5432
)
cur = con.cursor()

cur.execute("""
create table if not exists api_posts(
post_id int,
user_id int,
title text,
body text)""")

con.commit()
print("Table ready")

cur.execute("Delete From api_posts")

for post in first_posts:
    cur.execute("insert into api_posts(post_id, user_id, title, body) values(%s, %s, %s, %s)",
                (post["id"], post["userId"], post["title"], post["body"])
    )
con.commit()

cur.execute("select post_id, title from api_posts order by post_id")
rows = cur.fetchall()
for row in rows:
    print(row)

cur.close()
con.close()