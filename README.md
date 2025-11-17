📊 Task 3 – SQL for Data Analysis

This project contains SQL queries written for performing data analysis on an Ecommerce dataset.  
The database was created using **SQLiteOnline**, and CSV files were imported to form the following tables:

- `users`
- `products`
- `orders`
- `order_items`

Due to the import method, the columns were assigned generic names (`c1`, `c2`, `c3`…), so all queries use these column names.

---

📁 Dataset Structure (After Import)

🧑 users table
| Column | Meaning |
|--------|---------|
| c1 | user_id |
| c2 | first_name |
| c3 | last_name |
| c4 | email |
| c5 | country |

📦 products table
| Column | Meaning |
|--------|---------|
| c1 | product_id |
| c2 | product_name |
| c3 | price |

🧾 orders table
| Column | Meaning |
|--------|---------|
| c1 | order_id |
| c2 | user_id |
| c3 | order_date |
| c4 | total_amount |

### 📑 order_items table
| Column | Meaning |
|--------|---------|
| c1 | order_item_id |
| c2 | order_id |
| c3 | product_id |
| c4 | quantity |
| c5 | unit_price |

---

🛠 Tools Used
- **SQLiteOnline** – to create and query the database  
- **CSV files** – imported as tables  
- **SQL** – for data extraction and analysis  

---

📌 Tasks Completed
✔ 1. SELECT, WHERE, ORDER BY  
Basic filtering and sorting of users.

✔ 2. GROUP BY + Aggregations  
Counting users by country.

✔ 3. JOINS  
- INNER JOIN between users and orders  
- LEFT JOIN to show users without orders  

✔ 4. SUBQUERY  
Identify products ordered more than once.

✔ 5. Aggregates (SUM, AVG)  
Calculate:
- Total revenue  
- Average order value  

✔ 6. Create VIEW  
A reusable summary of:
- User spending  
- Total orders  
- Total revenue per user  

✔ 7. Index  
Added an index for faster lookups on the `orders` table.

---

 🧩 SQL File
All queries are in:

👉 **task3_queries.sql**

---

📸 Screenshots
All query outputs are stored in:

👉 **/screenshots/** folder  
(Each screenshot shows the query + output.)

---

✔ How to Run the Project
1. Open **https://sqliteonline.com/**
2. Create a new database.
3. Import the CSV files:
   - users.csv  
   - products.csv  
   - orders.csv  
   - order_items.csv  
4. Copy-paste queries from `task3_queries.sql`.
5. Run queries and observe outputs.
   
 **Task 3: SQL for Data Analysis**.

