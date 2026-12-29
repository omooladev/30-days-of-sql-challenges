-- ============================================================================
-- Day 21: Active Purchasing Customers
-- Campaign: #30DaysOfSQL
-- Author: Omosuyi Olawole
-- ============================================================================
--
-- Business Scenario:
-- Marketing wants to build a targeted audience of engaged customers who have
-- placed at least one order.
--
-- Objective:
-- Retrieve every customer that has an associated order on record, returning:
-- - Customer ID
-- - Company name (customer name)
-- - Country
-- sorted by customer ID ascending. Limit to the first 10 results.
--
-- First-Principle Technical Takeaways:
-- 1. Why `INNER JOIN` Needs `GROUP BY` (One-to-Many):
--    One customer can have many orders. Joining `customers` to `orders`
--    repeats that customer once for every order they placed.
--    `GROUP BY c.customer_id` shrinks those repeats back into one row per
--    customer.
--
-- 2. Why `EXISTS` Needs No `GROUP BY` (Filter, Not Join):
--    `WHERE EXISTS (...)` only filters `customers` — it never joins
--    `orders` rows onto the output. It asks a simple TRUE / FALSE question
--    for each customer: "Is there at least one order for this customer?"
--
--    Imagine Customer 1 placed 3 orders and Customer 2 placed 0:
--    - Solution 1 (`INNER JOIN`) pairs them up, turning 1 customer into 3 rows:
--        Customer 1 + Order 101  ──┐
--        Customer 1 + Order 102  ──┼─► 3 rows! Needs GROUP BY to squash to 1
--        Customer 1 + Order 103  ──┘
--    - Solution 2 (`EXISTS`) keeps rows strictly from `customers`:
--        Customer 1 ──► Order exists? YES (TRUE)  ──► Keep Customer 1 (1 row!)
--        Customer 2 ──► Order exists? NO  (FALSE) ──► Drop Customer 2
--
--    Even if a customer has 3,000 orders, `EXISTS` just returns a single
--    TRUE, so no duplicates are created and `GROUP BY` is unnecessary.
--    Inside `EXISTS`, `SELECT 1` is just a placeholder because SQL only
--    checks whether a row exists, not what column value is returned.
--
-- 3. Comparing Solution 1 (`INNER JOIN` + `GROUP BY`) vs Solution 2 (`EXISTS`):
--    - Same result: Both return the exact same active customers sorted by
--      `customer_id ASC`.
--    - Duplicates: Solution 1 creates duplicate customer rows first, then
--      removes them with `GROUP BY`. Solution 2 never creates duplicates.
--    - Speed on large data: Solution 1 checks all matching orders before
--      grouping. Solution 2 can stop searching as soon as it finds the FIRST
--      order for a customer (a "semi-join"), which is often less work when
--      customers have many orders.
--    - Portability: In Solution 1, PostgreSQL lets you omit `c.customer_name`
--      and `c.country` from `GROUP BY` only because `c.customer_id` is the
--      primary key. Some other SQL databases require all non-aggregated
--      columns in `GROUP BY`. Solution 2 works the same everywhere.
--    - Readability / intent: `EXISTS` reads closest to the business rule
--      ("placed at least one order").
--    - When to use which: Prefer `EXISTS` when you only need columns from
--      `customers`. Prefer `INNER JOIN` + `GROUP BY` when you also want
--      order totals (like `COUNT(ord.order_id)`).
--
-- ============================================================================

-- Solution 1: Using INNER JOIN + GROUP BY
SELECT 
	c.customer_id,
	c.customer_name,
	c.country 
FROM customers AS c
INNER JOIN orders AS ord ON c.customer_id = ord.customer_id
GROUP BY c.customer_id
ORDER BY customer_id ASC
LIMIT 10;


-- Alternative solution using EXISTS clause
SELECT 
	c.customer_id,
	c.customer_name,
	c.country 
FROM customers AS c
WHERE EXISTS (
	SELECT 1 FROM orders
	WHERE orders.customer_id = c.customer_id
)
ORDER BY customer_id ASC
LIMIT 10;

