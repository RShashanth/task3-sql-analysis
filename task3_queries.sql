✅ task3_queries.sql (Final Version)

- TASK 3: SQL FOR DATA ANALYSIS (Using SQLiteOnline)
- Database: Ecommerce (users, products, orders, order_items)
- Column names are generic (c1, c2, c3...) due to CSV import


- 1. BASIC SELECT / WHERE / ORDER BY

- Get first 10 users
SELECT c2 AS first_name, c3 AS last_name, c5 AS country
FROM users
LIMIT 10;

-- Users from India ordered by first name
SELECT c2 AS first_name, c3 AS last_name, c5 AS country
FROM users
WHERE c5 = 'India'
ORDER BY c2 ASC;

- 2. GROUP BY + AGGREGATE FUNCTION

- Count users by country
SELECT c5 AS country, COUNT(*) AS total_users
FROM users
GROUP BY c5;


- 3. JOINS (INNER + LEFT)
- INNER JOIN: orders + users
SELECT o.c1 AS order_id,
       u.c2 AS first_name,
       o.c4 AS total_amount
FROM orders o
INNER JOIN users u
    ON o.c2 = u.c1;

-- LEFT JOIN: users + orders
SELECT u.c2 AS first_name,
       o.c1 AS order_id,
       o.c4 AS total_amount
FROM users u
LEFT JOIN orders o
    ON u.c1 = o.c2;

- 4. SUBQUERY


- Products ordered more than once
SELECT p.c1 AS product_id,
       p.c2 AS product_name
FROM products p
WHERE p.c1 IN (
    SELECT c3
    FROM order_items
    GROUP BY c3
    HAVING SUM(c4) > 1
);



- 5. AGGREGATE: SUM & AVG


- Total revenue
SELECT SUM(c4) AS total_revenue
FROM orders;

- Average order value
SELECT AVG(c4) AS avg_order_value
FROM orders;



- 6. CREATE VIEW


CREATE VIEW user_spending AS
SELECT u.c1 AS user_id,
       u.c2 AS first_name,
       u.c4 AS email,
       COUNT(o.c1) AS total_orders,
       COALESCE(SUM(o.c4), 0) AS total_spent
FROM users u
LEFT JOIN orders o
    ON u.c1 = o.c2
GROUP BY u.c1;

-- View output
SELECT * FROM user_spending;



- 7. INDEX FOR OPTIMIZATION


CREATE INDEX idx_orders_userid ON orders(c2);