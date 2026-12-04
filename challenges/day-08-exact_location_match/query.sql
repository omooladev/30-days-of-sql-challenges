-- ============================================================================
-- Day 08: Exact Location Match
-- Campaign: #30DaysOfSQL
-- Author: Omosuyi Olawole
-- ============================================================================
--
-- Business Scenario:
-- The European regional sales lead needs a contact directory of all corporate customers based strictly in Germany.
--
-- Objective:
-- Produce a report that shows each
-- - Customer's ID
-- - Customer name
-- - Contact name
-- - City, and
-- - Country — sorted alphabetically by city.
--
-- First-Principle Technical Takeaways:
-- 1. SQL Runs in a Fixed Order:
--    FROM -> WHERE -> SELECT -> ORDER BY.
--    First it opens the table, then removes rows that don't match, then picks
--    the columns to show, and only at the end sorts the result.
--
-- 2. `=` Means "Exactly Equal":
--    `country = 'Germany'` only matches the exact word Germany.
--    It will not match "germany", "Germany " (with a space), or "West Germany".
--    If you need a partial match, use `LIKE` instead.
--
-- 3. Text Values Go in Single Quotes:
--    Write text like this: 'Germany'. Double quotes ("Germany") mean a column
--    name in PostgreSQL, so the query would fail.
--
-- 4. Uppercase and Lowercase Are Different:
--    'Germany' and 'germany' are not the same value.
--    To ignore case, lowercase both sides:
--    `WHERE LOWER(country) = 'germany'`.
--
-- 5. Rows With NULL Are Skipped:
--    `=` cannot match a missing value. If country is NULL, the row is not
--    returned. Use `country IS NULL` to find those rows.
--
-- 6. Add a Tie-Breaker When Sorting:
--    `ORDER BY city ASC` sorts by city, but customers in the same city can
--    come back in any order. Add `customer_id` to keep the order stable:
--    `ORDER BY city ASC, customer_id ASC`.
--
-- 7. Keep the Filter Simple So It Can Use an Index:
--    `country = 'Germany'` lets the database use an index on country.
--    Wrapping the column in a function, like `LOWER(country) = ...`, may stop
--    it from using that index.
-- ============================================================================

SELECT
    customer_id,
    customer_name,
    contact_name,
    city,
    country
FROM customers
WHERE country = 'Germany'
ORDER BY city ASC;
