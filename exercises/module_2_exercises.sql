-- ============================================================================
-- Module 2: Aggregation & Analysis - Practice Exercises
-- ============================================================================
-- This file contains exercises to help you master:
--   1. Aggregate Functions (COUNT, SUM, AVG, MIN, MAX)
--   2. GROUP BY and HAVING clauses
--   3. JOINs (INNER, LEFT, RIGHT)
-- 
-- Each exercise builds on the previous one, teaching concepts from first principles.
-- Try to solve each exercise BEFORE looking at the solution!
-- ============================================================================

-- ============================================================================
-- PART 1: AGGREGATE FUNCTIONS (The Building Blocks)
-- ============================================================================
-- Aggregate functions take multiple rows and return a single value.
-- Think of them as "summary" functions.

-- ----------------------------------------------------------------------------
-- Exercise 1.1: COUNT - Counting Rows
-- ----------------------------------------------------------------------------
-- COUNT(*) counts ALL rows, including NULLs
-- COUNT(column) counts only non-NULL values in that column

-- 🎯 Challenge: How many customers are there in total?
-- 💡 Hint: Use COUNT(*) on the customers table



-- ✅ Solution:
SELECT COUNT(*) AS total_customers FROM customers;
-- Expected Result: 5

-- 🧠 Understanding:
-- COUNT(*) counts every row in the table, regardless of NULL values.
-- The "AS total_customers" creates an alias (friendly name) for the result column.


-- ----------------------------------------------------------------------------
-- Exercise 1.2: COUNT with DISTINCT
-- ----------------------------------------------------------------------------
-- COUNT(DISTINCT column) counts unique values only

-- 🎯 Challenge: How many different countries do our customers come from?
-- 💡 Hint: Use COUNT(DISTINCT country)



-- ✅ Solution:
SELECT COUNT(DISTINCT country) AS unique_countries FROM customers;
-- Expected Result: 3 (USA, UK, Canada)


-- ----------------------------------------------------------------------------
-- Exercise 1.3: SUM - Adding Values
-- ----------------------------------------------------------------------------
-- SUM() adds up all values in a numeric column

-- 🎯 Challenge: What is the total stock quantity of all products combined?
-- 💡 Hint: Use SUM(stock_quantity) on the products table



-- ✅ Solution:
SELECT SUM(stock_quantity) AS total_stock FROM products;
-- Expected Result: 405 (50 + 200 + 15 + 40 + 100)


-- ----------------------------------------------------------------------------
-- Exercise 1.4: AVG - Calculating Averages
-- ----------------------------------------------------------------------------
-- AVG() calculates the mean of numeric values

-- 🎯 Challenge: What is the average price of all products in the 'Electronics' category?
-- 💡 Hint: Combine AVG() with a WHERE clause to filter by category



-- ✅ Solution:
SELECT AVG(price) AS avg_electronics_price 
FROM products 
WHERE category = 'Electronics';
-- Expected Result: 612.75 ((1200.00 + 25.50) / 2)

-- 🧠 Understanding:
-- The WHERE clause filters rows BEFORE the aggregation happens.
-- Only Electronics products (Laptop Pro @ $1200 and Wireless Mouse @ $25.50) are included.


-- ----------------------------------------------------------------------------
-- Exercise 1.5: MIN and MAX - Finding Extremes
-- ----------------------------------------------------------------------------
-- MIN() finds the smallest value, MAX() finds the largest

-- 🎯 Challenge: What is the cheapest and most expensive product price?
-- 💡 Hint: You can use multiple aggregate functions in one SELECT



-- ✅ Solution:
SELECT 
    MIN(price) AS cheapest_price,
    MAX(price) AS most_expensive_price
FROM products;
-- Expected Result: cheapest = 12.00, most_expensive = 1200.00


-- ============================================================================
-- PART 2: GROUP BY - Slicing Data into Categories
-- ============================================================================
-- GROUP BY divides rows into groups and applies aggregate functions to each group.
-- Think of it as "for each category, calculate the total/count/average..."

-- ----------------------------------------------------------------------------
-- Exercise 2.1: Basic GROUP BY
-- ----------------------------------------------------------------------------
-- 🎯 Challenge: Count how many products are in each category
-- 💡 Hint: SELECT the category AND the aggregate, then GROUP BY category



-- ✅ Solution:
SELECT category, COUNT(*) AS product_count
FROM products
GROUP BY category;
-- Expected Result:
-- Electronics: 2
-- Furniture: 2
-- Accessories: 1

-- 🧠 Understanding:
-- Without GROUP BY, COUNT(*) would count ALL products (5).
-- With GROUP BY category, it counts products in each category separately.


-- ----------------------------------------------------------------------------
-- Exercise 2.2: GROUP BY with SUM
-- ----------------------------------------------------------------------------
-- 🎯 Challenge: What is the total stock value (price × stock_quantity) per category?
-- 💡 Hint: SUM(price * stock_quantity) grouped by category



-- ✅ Solution:
SELECT 
    category, 
    SUM(price * stock_quantity) AS total_stock_value
FROM products
GROUP BY category;
-- Expected Result:
-- Electronics: (1200*50) + (25.50*200) = 60,000 + 5,100 = 65,100
-- Furniture: (350*15) + (45*40) = 5,250 + 1,800 = 7,050
-- Accessories: 12*100 = 1,200


-- ----------------------------------------------------------------------------
-- Exercise 2.3: GROUP BY with Multiple Columns
-- ----------------------------------------------------------------------------
-- 🎯 Challenge: Count orders by status and year (extract year from order_date)
-- 💡 Hint: Use EXTRACT(YEAR FROM order_date)



-- ✅ Solution:
SELECT 
    EXTRACT(YEAR FROM order_date) AS order_year,
    status, 
    COUNT(*) AS order_count
FROM orders
GROUP BY EXTRACT(YEAR FROM order_date), status;


-- ----------------------------------------------------------------------------
-- Exercise 2.4: HAVING - Filtering Groups
-- ----------------------------------------------------------------------------
-- HAVING filters AFTER aggregation (WHERE filters BEFORE aggregation)
-- Use HAVING when you need to filter based on aggregate results

-- 🎯 Challenge: Find categories that have more than 1 product
-- 💡 Hint: GROUP BY category, then HAVING COUNT(*) > 1



-- ✅ Solution:
SELECT category, COUNT(*) AS product_count
FROM products
GROUP BY category
HAVING COUNT(*) > 1;
-- Expected Result: Electronics (2), Furniture (2)

-- 🧠 Understanding:
-- WHERE category = 'Electronics'  → filters BEFORE counting
-- HAVING COUNT(*) > 1             → filters AFTER counting


-- ----------------------------------------------------------------------------
-- Exercise 2.5: WHERE + GROUP BY + HAVING (The Full Stack)
-- ----------------------------------------------------------------------------
-- 🎯 Challenge: For products priced over $20, find categories with total stock > 50
-- 💡 Hint: WHERE filters first, then GROUP BY, then HAVING



-- ✅ Solution:
SELECT category, SUM(stock_quantity) AS total_stock
FROM products
WHERE price > 20
GROUP BY category
HAVING SUM(stock_quantity) > 50;
-- Expected Result: Electronics (50 + 200 = 250)

-- 🧠 Order of Operations:
-- 1. FROM: Start with products table
-- 2. WHERE: Keep only products with price > $20 (excludes Coffee Mug @ $12)
-- 3. GROUP BY: Group remaining rows by category
-- 4. HAVING: Keep only groups with total stock > 50


-- ============================================================================
-- PART 3: JOINS - Connecting Tables Together
-- ============================================================================
-- JOINs combine rows from different tables based on related columns.
-- The most common link is foreign key → primary key.

-- ----------------------------------------------------------------------------
-- Exercise 3.1: INNER JOIN - Only Matching Rows
-- ----------------------------------------------------------------------------
-- INNER JOIN returns only rows where there's a match in both tables

-- 🎯 Challenge: List all orders with the customer's first and last name
-- 💡 Hint: JOIN orders with customers using customer_id



-- ✅ Solution:
SELECT 
    o.order_id,
    c.first_name,
    c.last_name,
    o.order_date,
    o.status
FROM orders o
INNER JOIN customers c ON o.customer_id = c.customer_id;
-- All 5 orders will be shown with their customer names

-- 🧠 Understanding:
-- "o" and "c" are table aliases (shortcuts)
-- ON specifies how the tables are related
-- Only rows with matching customer_id in BOTH tables are included


-- ----------------------------------------------------------------------------
-- Exercise 3.2: LEFT JOIN - All Rows from Left Table
-- ----------------------------------------------------------------------------
-- LEFT JOIN returns ALL rows from the left table, plus matching rows from right
-- Non-matching rows get NULL for the right table's columns

-- 🎯 Challenge: List ALL customers and the ID of orders they've placed (if any)
--              Include customers who haven't ordered anything!
-- 💡 Hint: customers LEFT JOIN orders



-- ✅ Solution:
SELECT 
    c.first_name,
    c.last_name,
    o.order_id
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id;
-- Result: John appears twice (2 orders), Liam has NULL for order_id (no orders)

-- 🧠 Understanding:
-- Liam Wilson (customer_id = 5) has no orders, but still appears
-- His order_id will be NULL because there's no match in the orders table


-- ----------------------------------------------------------------------------
-- Exercise 3.3: Counting with LEFT JOIN
-- ----------------------------------------------------------------------------
-- 🎯 Challenge: Count how many orders each customer has placed (include customers with 0 orders)
-- 💡 Hint: LEFT JOIN, GROUP BY, and COUNT(order_id) not COUNT(*)



-- ✅ Solution:
SELECT 
    c.first_name,
    c.last_name,
    COUNT(o.order_id) AS order_count
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name;
-- Result: John=2, Alice=1, Bob=1, Emma=1, Liam=0

-- 🧠 Why COUNT(o.order_id) and not COUNT(*)?
-- COUNT(*) counts rows, including NULL matches (would give Liam = 1)
-- COUNT(o.order_id) counts only non-NULL order_ids (gives Liam = 0)


-- ----------------------------------------------------------------------------
-- Exercise 3.4: Multi-Table JOINs
-- ----------------------------------------------------------------------------
-- You can chain multiple JOINs to connect several tables

-- 🎯 Challenge: What products did each customer order? Show customer name, product name, quantity
-- 💡 Hint: customers → orders → order_items → products



-- ✅ Solution:
SELECT 
    c.first_name,
    c.last_name,
    p.product_name,
    oi.quantity
FROM customers c
INNER JOIN orders o ON c.customer_id = o.customer_id
INNER JOIN order_items oi ON o.order_id = oi.order_id
INNER JOIN products p ON oi.product_id = p.product_id;

-- 🧠 The Chain:
-- customers → orders (customer_id)
-- orders → order_items (order_id)
-- order_items → products (product_id)


-- ============================================================================
-- PART 4: CHALLENGE EXERCISES (Combining Everything!)
-- ============================================================================

-- ----------------------------------------------------------------------------
-- Challenge 4.1: Revenue per Product
-- ----------------------------------------------------------------------------
-- 🎯 Calculate the total revenue generated by each product
--    Revenue = quantity × unit_price from order_items
--    Show product_name and total_revenue, ordered by revenue descending



-- ✅ Solution:
SELECT 
    p.product_name,
    SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM products p
LEFT JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_revenue DESC NULLS LAST;
-- Laptop Pro = 2400 (2 sold at 1200 each)
-- Ergonomic Chair = 350
-- Wireless Mouse = NOT IN ORDER_ITEMS (revenue = 0 or NULL)


-- ----------------------------------------------------------------------------
-- Challenge 4.2: Big Spender Orders
-- ----------------------------------------------------------------------------
-- 🎯 Find order_id and total amount for orders where total > $500
-- 💡 Think about: which aggregation? which filter (WHERE or HAVING)?



-- ✅ Solution:
SELECT 
    order_id,
    SUM(quantity * unit_price) AS order_total
FROM order_items
GROUP BY order_id
HAVING SUM(quantity * unit_price) > 500;
-- Order 1: 1200 + 25.50 = 1225.50
-- Order 2: 350
-- Order 5: 1200
-- Result: Orders 1 and 5 qualify (both have Laptop Pro)


-- ----------------------------------------------------------------------------
-- Challenge 4.3: Customer Spending Summary
-- ----------------------------------------------------------------------------
-- 🎯 For each customer, show their name, total number of orders, 
--    and total amount spent. Include customers with $0 spent.
-- 💡 This requires multiple JOINs and careful NULL handling!



-- ✅ Solution:
SELECT 
    c.first_name,
    c.last_name,
    COUNT(DISTINCT o.order_id) AS total_orders,
    COALESCE(SUM(oi.quantity * oi.unit_price), 0) AS total_spent
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
LEFT JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY total_spent DESC;

-- 🧠 Understanding:
-- COALESCE(value, 0) → returns 0 if value is NULL
-- COUNT(DISTINCT order_id) → counts unique orders (not duplicate items)
-- LEFT JOINs ensure Liam (no orders) is included with 0


-- ----------------------------------------------------------------------------
-- Challenge 4.4: Products Never Ordered
-- ----------------------------------------------------------------------------
-- 🎯 Find products that have never been ordered



-- ✅ Solution:
SELECT p.product_name
FROM products p
LEFT JOIN order_items oi ON p.product_id = oi.product_id
WHERE oi.order_item_id IS NULL;
-- No results if all products have been ordered at least once
-- Or shows products like "Wireless Mouse" if it was never in order_items


-- ----------------------------------------------------------------------------
-- Challenge 4.5: Monthly Sales Report
-- ----------------------------------------------------------------------------
-- 🎯 Create a monthly sales report showing:
--    - Month and Year
--    - Number of orders
--    - Total revenue
-- Only for delivered orders



-- ✅ Solution:
SELECT 
    TO_CHAR(o.order_date, 'YYYY-MM') AS month,
    COUNT(DISTINCT o.order_id) AS num_orders,
    SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM orders o
INNER JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.status = 'Delivered'
GROUP BY TO_CHAR(o.order_date, 'YYYY-MM')
ORDER BY month;


-- ============================================================================
-- BONUS: Quick Reference
-- ============================================================================
/*
┌─────────────────────────────────────────────────────────────────────────────┐
│                         SQL Execution Order                                  │
├─────────────────────────────────────────────────────────────────────────────┤
│  1. FROM       → Select the table(s)                                        │
│  2. JOIN       → Combine tables                                             │
│  3. WHERE      → Filter rows (before aggregation)                           │
│  4. GROUP BY   → Create groups                                              │
│  5. HAVING     → Filter groups (after aggregation)                          │
│  6. SELECT     → Choose columns and calculate aggregates                    │
│  7. ORDER BY   → Sort results                                               │
│  8. LIMIT      → Limit number of rows                                       │
└─────────────────────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────────────────────────┐
│                         JOIN Types Cheat Sheet                               │
├─────────────────────────────────────────────────────────────────────────────┤
│  INNER JOIN    → Only matching rows from both tables                        │
│  LEFT JOIN     → All rows from left + matching from right (NULLs if none)   │
│  RIGHT JOIN    → All rows from right + matching from left (NULLs if none)   │
│  FULL JOIN     → All rows from both (NULLs where no match)                  │
│  CROSS JOIN    → Every row from left × every row from right (cartesian)     │
└─────────────────────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────────────────────────┐
│                         Common Mistakes                                      │
├─────────────────────────────────────────────────────────────────────────────┤
│  ✗ Using WHERE with aggregates    → Use HAVING instead                      │
│  ✗ COUNT(*) with LEFT JOIN        → Use COUNT(column) for accurate counts   │
│  ✗ Missing GROUP BY columns       → SELECT columns must be in GROUP BY      │
│  ✗ Forgetting table aliases       → Use aliases for clarity in JOINs        │
└─────────────────────────────────────────────────────────────────────────────┘
*/

-- Happy querying! 🎉
