# Module 3: Advanced Techniques

This module covers powerful tools for complex data analysis and reporting.

## 1. Subqueries
A subquery is a query nested inside another query.

**Example:** Find products that are more expensive than the average product price.
```sql
SELECT product_name, price
FROM products
WHERE price > (SELECT AVG(price) FROM products);
```

## 2. Common Table Expressions (CTEs)
CTEs allow you to define a temporary result set that you can reference within a `SELECT`, `INSERT`, `UPDATE`, or `DELETE` statement. They make complex queries more readable.

**Syntax:**
```sql
WITH cte_name AS (
    SELECT column1, column2
    FROM table_name
    WHERE condition
)
SELECT * FROM cte_name;
```

**Example:** Calculate the total sales per customer, then find customers who spent more than $500.
```sql
WITH CustomerTotals AS (
    SELECT c.customer_id, c.first_name, SUM(oi.quantity * oi.unit_price) as total_spent
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
    JOIN order_items oi ON o.order_id = oi.order_id
    GROUP BY c.customer_id, c.first_name
)
SELECT * 
FROM CustomerTotals
WHERE total_spent > 500;
```

## 3. Window Functions
Window functions perform calculations across a set of table rows that are somehow related to the current row. Unlike aggregate functions, they do not cause rows to become grouped into a single output row.

**Syntax:**
```sql
FUNCTION_NAME() OVER (PARTITION BY column ORDER BY column)
```

### Ranking (`RANK`, `DENSE_RANK`, `ROW_NUMBER`)
**Example:** Rank products by price within each category.
```sql
SELECT 
    product_name, 
    category, 
    price,
    RANK() OVER (PARTITION BY category ORDER BY price DESC) as price_rank
FROM products;
```

### Running Totals (`SUM` over a window)
**Example:** Calculate a running total of sales over time.
```sql
SELECT 
    order_date, 
    order_id, 
    amount,
    SUM(amount) OVER (ORDER BY order_date) as running_total
FROM (
    -- Subquery to get order totals first
    SELECT o.order_date, o.order_id, SUM(oi.quantity * oi.unit_price) as amount
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    GROUP BY o.order_date, o.order_id
) sub;
```

### `LEAD` and `LAG`
Access data from the next row (`LEAD`) or previous row (`LAG`) without a self-join.

**Example:** Compare an order's amount to the previous order's amount.
```sql
SELECT 
    order_id, 
    amount,
    LAG(amount, 1) OVER (ORDER BY order_date) as previous_order_amount
FROM (
    SELECT o.order_id, o.order_date, SUM(oi.quantity * oi.unit_price) as amount
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    GROUP BY o.order_id, o.order_date
) sub;
```

## 4. CASE Statements
The `CASE` statement goes through conditions and returns a value when the first condition is met (like an if-then-else statement).

**Example:** Categorize orders based on their total value.
```sql
SELECT 
    order_id,
    total_amount,
    CASE
        WHEN total_amount > 1000 THEN 'High Value'
        WHEN total_amount > 100 THEN 'Medium Value'
        ELSE 'Low Value'
    END as order_category
FROM (
    SELECT o.order_id, SUM(oi.quantity * oi.unit_price) as total_amount
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    GROUP BY o.order_id
) sub;
```

---
**Next Step:** Go to `exercises/module_3_challenges.md` to master these concepts!
