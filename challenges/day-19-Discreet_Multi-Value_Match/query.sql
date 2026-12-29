-- ============================================================================
-- Day 19: Discreet Multi-Value Match
-- Campaign: #30DaysOfSQL
-- Author: Omosuyi Olawole
-- ============================================================================
--
-- Business Scenario:
-- Logistics needs to track all shipments handled specifically by their two
-- express courier partners: Speedy Express (Shipper ID 1) and Federal
-- Shipping (Shipper ID 3).
--
-- Objective:
-- Retrieve each matching order, returning:
-- - Order ID
-- - Customer ID
-- - Shipper ID
-- - Order date
-- sorted by order ID ascending. Limit results to the first 10 rows.
--
-- First-Principle Technical Takeaways:
-- 1. Order of Execution (`FROM -> WHERE -> SELECT -> ORDER BY -> LIMIT`):
--    PostgreSQL reads `orders`, filters for shipper 1 or 3, selects the
--    columns, sorts by `order_id`, and only then keeps the first 10 rows.
--
-- 2. `OR` vs `IN` for Matching a List:
--    `shipper_id = 1 OR shipper_id = 3` works well for two values. When the
--    list grows, `shipper_id IN (1, 3)` does the exact same thing in a
--    shorter, cleaner way.
--
-- 3. Table Aliases (`AS ord`):
--    Naming `orders AS ord` gives the table a short nickname. It is optional
--    for a single table, but it builds a good habit for multi-table joins.
--
-- 4. Always Sort Before Using `LIMIT`:
--    `ORDER BY order_id` makes sure `LIMIT 10` returns the 10 lowest order
--    IDs every time, instead of 10 random rows.
--
-- 5. Check Requested Columns:
--    The objective also asks for `order_date`. Right now the `SELECT` list
--    only returns `order_id`, `customer_id`, and `shipper_id` — add
--    `ord.order_date` to match the full requirement.
--
-- ============================================================================
SELECT 
    ord.order_id,
    ord.customer_id,
    ord.shipper_id
FROM orders AS ord
WHERE shipper_id = 1 OR shipper_id = 3
ORDER BY order_id
LIMIT 10;