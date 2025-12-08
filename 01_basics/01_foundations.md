# Module 1: The Foundations (Data Retrieval)

In this module, we will learn how to "ask" the database for information. This is the core of SQL.

## 1. The `SELECT` Statement
The `SELECT` statement is used to select data from a database.

**Syntax:**
```sql
SELECT column1, column2 FROM table_name;
```

**Example:** Get all customer names.
```sql
SELECT first_name, last_name FROM customers;
```

**Select All:** Use `*` to select all columns.
```sql
SELECT * FROM products;
```

## 2. Filtering with `WHERE`
The `WHERE` clause is used to filter records. It extracts only those records that fulfill a specified condition.

**Operators:** `=`, `>`, `<`, `>=`, `<=`, `<>` (not equal).

**Example:** Find products that cost more than $100.
```sql
SELECT * FROM products WHERE price > 100;
```

**Logical Operators:** `AND`, `OR`, `NOT`.

**Example:** Find Electronics that cost more than $100.
```sql
SELECT * FROM products 
WHERE category = 'Electronics' AND price > 100;
```

## 3. Special Operators
*   `IN`: Specify multiple possible values for a column.
    ```sql
    SELECT * FROM customers WHERE country IN ('USA', 'Canada');
    ```
*   `BETWEEN`: Select values within a given range.
    ```sql
    SELECT * FROM products WHERE price BETWEEN 50 AND 500;
    ```
*   `LIKE`: Search for a pattern. `%` represents zero, one, or multiple characters.
    ```sql
    -- Find customers whose last name starts with 'S'
    SELECT * FROM customers WHERE last_name LIKE 'S%';
    ```
*   `IS NULL`: Check for empty values.
    ```sql
    SELECT * FROM orders WHERE status IS NULL;
    ```

## 4. Sorting with `ORDER BY`
Sort the result-set in ascending (`ASC`) or descending (`DESC`) order.

**Example:** List products from most expensive to cheapest.
```sql
SELECT * FROM products ORDER BY price DESC;
```

## 5. Limiting Results
Use `LIMIT` to specify the number of records to return.

**Example:** Get the top 3 most expensive products.
```sql
SELECT * FROM products ORDER BY price DESC LIMIT 3;
```

---
**Next Step:** Go to `exercises/module_1_challenges.md` to practice what you've learned!
