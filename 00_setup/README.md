# Module 0: Environment Setup

Before we start querying, we need to build our "TechTrends" store database.

## 1. Prerequisites
*   Ensure you have **PostgreSQL** installed and running.
*   You should have a way to run SQL queries (e.g., `psql` command line, pgAdmin, DBeaver, or VS Code with an SQL extension).

## 2. Create the Database
First, create a new database for this project.
```sql
CREATE DATABASE techtrends;
```
Connect to this database before running the scripts below.

## 3. Schema Creation
We need to create 4 tables. Run the following SQL commands:

```sql
-- Customers Table
CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    join_date DATE DEFAULT CURRENT_DATE,
    country VARCHAR(50)
);

-- Products Table
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10, 2),
    stock_quantity INT
);

-- Orders Table
CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20) CHECK (status IN ('Pending', 'Shipped', 'Delivered', 'Cancelled'))
);

-- Order Items Table (Junction table for Many-to-Many relationship)
CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    quantity INT,
    unit_price DECIMAL(10, 2)
);
```

## 4. Seed Data
Now, let's populate the tables with some mock data so we have something to query.

```sql
-- Insert Customers
INSERT INTO customers (first_name, last_name, email, country) VALUES
('John', 'Doe', 'john.doe@example.com', 'USA'),
('Alice', 'Smith', 'alice.smith@example.com', 'UK'),
('Bob', 'Johnson', 'bob.j@example.com', 'USA'),
('Emma', 'Brown', 'emma.b@example.com', 'Canada'),
('Liam', 'Wilson', 'liam.w@example.com', 'UK');

-- Insert Products
INSERT INTO products (product_name, category, price, stock_quantity) VALUES
('Laptop Pro', 'Electronics', 1200.00, 50),
('Wireless Mouse', 'Electronics', 25.50, 200),
('Ergonomic Chair', 'Furniture', 350.00, 15),
('Desk Lamp', 'Furniture', 45.00, 40),
('Coffee Mug', 'Accessories', 12.00, 100);

-- Insert Orders
INSERT INTO orders (customer_id, order_date, status) VALUES
(1, '2023-10-01 10:00:00', 'Delivered'),
(2, '2023-10-02 14:30:00', 'Shipped'),
(1, '2023-10-05 09:15:00', 'Pending'),
(3, '2023-10-06 11:00:00', 'Cancelled'),
(4, '2023-10-07 16:45:00', 'Delivered');

-- Insert Order Items
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
(1, 1, 1, 1200.00), -- John bought a Laptop
(1, 2, 1, 25.50),   -- John bought a Mouse
(2, 3, 1, 350.00),  -- Alice bought a Chair
(3, 5, 2, 12.00),   -- John bought 2 Mugs (Pending)
(4, 4, 1, 45.00),   -- Bob bought a Lamp (Cancelled)
(5, 1, 1, 1200.00); -- Emma bought a Laptop
```

## 5. Verification
Run this query to make sure everything is working:
```sql
SELECT * FROM customers;
```
You should see 5 rows of customer data.
