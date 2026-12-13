# HarryShop: E-commerce SQL Database

A MySQL project that models a small online store selling developer-themed merchandise (hoodies, mugs, notebooks, stickers). It includes a normalized schema, sample data, and a set of analysis queries covering revenue, best-selling products, and cancelled orders.

## Tech Stack

- MySQL 8.0
- SQL: DDL, DML, joins, aggregation (`SUM`, `COUNT`, `GROUP BY`, `ORDER BY`)

## Database Schema

The database `harryshop` has five tables:

| Table | Description |
|---|---|
| `customers` | Customer name, email, city, signup date |
| `products` | Product name, category, price, stock |
| `orders` | One row per order, with customer, date and status (`Delivered`, `Pending`, `Cancelled`) |
| `order_items` | Products and quantities inside each order |
| `payments` | Payment mode, amount and date for each paid order |

### Relationships

```
customers (1) ──< orders (1) ──< order_items >── (1) products
                     │
                     └──< payments
```

- A customer can place many orders.
- An order can contain many products (via `order_items`).
- An order has at most one payment record here (cancelled and pending orders have none).

## Sample Data

| Table | Rows |
|---|---|
| customers | 20 |
| products | 20 |
| orders | 20 |
| order_items | 22 |
| payments | 15 |

All data is fictional and created for demonstration.

## Project Structure

```
.
├── ecommerce-tables.sql           # Creates the database and tables
├── ecommerce-populate_tables.sql  # Inserts the sample data
└── analysis_queries.sql           # Analysis queries
```

## How to Run

Run the files in this order. Run the populate file **only once**, otherwise rows will be duplicated.

**Linux / macOS / Command Prompt**

```bash
mysql -u root -p < ecommerce-tables.sql
mysql -u root -p < ecommerce-populate_tables.sql
mysql -u root -p < analysis_queries.sql
```

**PowerShell / MySQL client**

PowerShell does not support the `<` operator. Open the MySQL client instead and use `source`:

```sql
mysql -u root -p

source path/to/ecommerce-tables.sql
source path/to/ecommerce-populate_tables.sql
source path/to/analysis_queries.sql
```

Use forward slashes in the path, for example `C:/Users/you/harryshop-sql/ecommerce-tables.sql`.

**MySQL Workbench**

Open each file with *File → Open SQL Script* and run it with the lightning-bolt button, in the same order.

To start over, run `DROP DATABASE IF EXISTS harryshop;` and repeat the steps.

## Analysis Queries

| Query | Purpose | Result on sample data |
|---|---|---|
| A. Total revenue | Sum of all payments | 21,075 |
| B. Revenue by product | Revenue from delivered orders, per product | Python Hoodie leads with 3,998 |
| C. Best-selling products | Total quantity sold per product | DSA Notebook, SQL Cheat Sheet and Terminal Stickers (3 each) |
| D. Cancelled orders | Count of orders with status `Cancelled` | 3 |

Example (revenue by product, delivered orders only):

```sql
SELECT p.product_name, SUM(oi.quantity * p.price) AS revenue
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
JOIN orders o ON oi.order_id = o.order_id
WHERE o.order_status = 'Delivered'
GROUP BY p.product_name
ORDER BY revenue DESC;
```

The revenue in Query B adds up to the same 21,075 as the payments total in Query A, which confirms the data is consistent.

## Possible Extensions

- Revenue by product category and by city
- Top customers by total spend
- Monthly revenue trend
- Average order value and payment mode breakdown
- Indexes on foreign keys, and `ON DELETE` rules

## Author

**Mohammad Hussain**
B.Tech Computer Engineering, NIT Srinagar
[LinkedIn](https://www.linkedin.com/in/mohammadhussain-62377a276) · [GitHub](https://github.com/mohdhusainnn)
