-- ============================================================================
-- Day 18: Date & Price Boundary Searches
-- Campaign: #30DaysOfSQL
-- Author: Omosuyi Olawole
-- ============================================================================
--
-- Business Scenario:
-- The accounting auditor is examining all transactions registered during the
-- month of July 1996 (July 1 through July 31, inclusive).
--
-- Objective:
-- Retrieve each order that falls within this window, returning:
-- - Order ID
-- - Customer ID
-- - Assigned employee ID
-- - Order date
-- sorted by order date ascending.
--
-- First-Principle Technical Takeaways:
-- 1. Order of Execution (`FROM -> WHERE -> SELECT -> ORDER BY`):
--    PostgreSQL reads `orders`, keeps only July 1996 orders in `WHERE`,
--    picks the four requested columns, and sorts by `order_date` from
--    earliest to latest.
--
-- 2. `BETWEEN` Includes Both Dates:
--    `order_date BETWEEN '1996-07-01' AND '1996-07-31'` includes both the
--    first day and the last day of July. It is the same as writing
--    `order_date >= '1996-07-01' AND order_date <= '1996-07-31'`.
--
-- 3. Always Write Dates as `YYYY-MM-DD`:
--    ISO format (`'1996-07-01'`) is understood the same way everywhere in
--    PostgreSQL, no matter what your computer's date setting is.
--
-- 4. `DATE` vs `TIMESTAMP` Tip:
--    `orders.order_date` is a `DATE` (no time part), so `BETWEEN` covers the
--    whole last day. If the column also stored time (`TIMESTAMP`), you would
--    use `< '1996-08-01'` so orders later on July 31 are not missed.
--
-- 5. Put the Earlier Date First:
--    With `BETWEEN`, the smaller date must come first. Swapping the two
--    dates returns zero rows.
--
-- ============================================================================

SELECT order_id, 
    customer_id,
    employee_id,
    order_date
FROM orders
WHERE order_date BETWEEN '1996-07-01' AND '1996-07-31'
ORDER BY order_date;