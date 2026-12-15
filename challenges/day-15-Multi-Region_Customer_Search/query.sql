-- ============================================================================
-- Day 15: Multi-Region Customer Search
-- Campaign: #30DaysOfSQL
-- Author: Omosuyi Olawole
-- ============================================================================
--
-- Business Scenario:
-- The Latin America marketing division is conducting outreach to clients
-- located in either Brazil, Mexico, or Argentina.
--
-- Objective:
-- Retrieve each matching customer's:
-- - Customer ID
-- - Company name (customer name)
-- - City
-- - Country
-- sorted alphabetically first by country, then by company name.
--
-- First-Principle Technical Takeaways:
-- 1. Order of Execution (`FROM -> WHERE -> SELECT -> ORDER BY`):
--    PostgreSQL reads `customers`, keeps rows matching any of the three
--    countries in `WHERE`, picks the four requested columns, and finally sorts
--    the matching customers.
--
-- 2. `IN (...)` Is Cleaner Than Repeating `OR`:
--    `country IN ('Brazil', 'Mexico', 'Argentina')` means the same thing as
--    `country = 'Brazil' OR country = 'Mexico' OR country = 'Argentina'`.
--    `IN` is shorter, avoids repeating the column name, helps prevent typos,
--    and runs the exact same way in PostgreSQL.
--
-- 3. Case-Sensitive Text Matching:
--    `customers.country` stores text (`VARCHAR(100) NOT NULL`). In PostgreSQL,
--    `=` and `IN` check exact letter casing and spaces—`'Brazil'` matches,
--    while `'brazil'` or `'Brazil '` would not.
--
-- 4. How `NULL` Works with `IN`:
--    Even if a `NULL` appeared in an `IN` list, it only fails that single
--    check and does not break the other valid matches (unlike `NOT IN`). Here
--    `country` is `NOT NULL` and none of the country names are `NULL`, so
--    every row evaluates cleanly.
--
-- 5. Sorting by Two Columns (`country ASC, customer_name ASC`):
--    PostgreSQL sorts alphabetically by `country` first (`Argentina`, then
--    `Brazil`, then `Mexico`), and then sorts `customer_name` from A to Z
--    within each country.
--
-- ============================================================================

-- Using IN operator to filter customers based on country
SELECT 
	customer_id,
	customer_name,
	city,
	country
FROM customers
WHERE country IN ('Brazil', 'Mexico', 'Argentina')
ORDER BY country ASC, customer_name ASC

-- ALTERNATIVE SOLUTION 2 (OR operator)
SELECT 
	customer_id,
	customer_name,
	city,
	country
FROM customers
WHERE country = 'Brazil'
	OR country = 'Mexico'
	OR country = 'Argentina'
ORDER BY country ASC, customer_name ASC