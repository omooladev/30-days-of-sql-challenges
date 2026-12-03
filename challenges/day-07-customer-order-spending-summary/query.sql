-- ============================================================================
-- Day 07: Customer Order Spending Summary
-- Campaign: #30DaysOfSQL
-- Author: Omosuyi Olawole
-- ============================================================================
--
-- Business Scenario:
-- Account management needs to calculate the total gross spend for
-- Customer ID 90 (Wilman Kala) across all their orders.
--
-- Objective:
-- Produce a one-row summary showing:
-- - The customer's ID
-- - The customer's name
-- - The total number of distinct orders placed
-- - The total quantity of units purchased
-- - The total gross spend (sum of quantity * unit price per line item),
--   rounded to 2 decimal places
--
-- First-Principle Technical Takeaways:
-- 1. Why We Use `COUNT(DISTINCT o.order_id)` (Handling 1-to-Many Joins):
--    Joining `customers -> orders -> order_details -> products` turns each
--    order into multiple rows (one row per item in the order). If you used
--    `COUNT(o.order_id)`, it would count items instead of orders and give a
--    number that is too high. `COUNT(DISTINCT o.order_id)` counts each order
--    only once, while `SUM(ord.quantity)` and `SUM(ord.quantity * p.price)`
--    add up every item's units and cost.
--
-- 2. Collapsing Rows with `GROUP BY`:
--    `GROUP BY c.customer_id, c.customer_name` combines all of Customer 90's
--    item rows into a single summary row. Any column in `SELECT` that is not
--    inside `COUNT()` or `SUM()` should be listed in `GROUP BY`. Including both
--    columns ensures the query works cleanly across all SQL databases.
--
-- 3. Add First, Round Last (`ROUND(SUM(...), 2)`):
--    The query multiplies `ord.quantity * p.price` and adds all line items
--    together with `SUM()` before rounding with `ROUND(..., 2)`. Rounding at
--    the very end keeps the math exact and prevents small rounding errors from
--    building up across many items. (In PostgreSQL, `ROUND(value, 2)` also
--    requires an exact decimal type like `numeric`, not a floating-point type.)
--
-- 4. How SQL Runs This Query Step by Step:
--    SQL processes the query in this order: `FROM/JOIN -> WHERE -> GROUP BY -> SELECT`.
--    First it connects the tables, then `WHERE c.customer_id = 90` filters out
--    all other customers before any grouping or math happens, then `GROUP BY`
--    groups the matching rows, and finally `SELECT` calculates the totals.
--
-- 5. What `INNER JOIN` Assumes:
--    Chaining `JOIN` (`INNER JOIN`) only keeps customers who have matching
--    orders and items. This works because Customer 90 has orders, but a
--    customer with zero orders would be left out (returning no rows instead of
--    `0` totals—which would require `LEFT JOIN` and `COALESCE`).
-- ============================================================================

SELECT 
	c.customer_id,
	c.customer_name,
	COUNT(DISTINCT o.order_id) AS total_orders,
	SUM(ord.quantity) AS total_quantity,
	ROUND(SUM(ord.quantity*p.price),2) AS total_gross
FROM customers AS c
JOIN orders AS o ON c.customer_id=o.customer_id
JOIN order_details AS ord ON o.order_id=ord.order_id
JOIN products AS p ON ord.product_id=p.product_id
WHERE c.customer_id=90
GROUP BY c.customer_id, c.customer_name