-- ============================================================================
-- Day 16: Precedence & Grouping Logic
-- Campaign: #30DaysOfSQL
-- Author: Omosuyi Olawole
-- ============================================================================
--
-- Business Scenario:
-- The European logistics coordinator wants a contact list of regional branch
-- customers from Germany or France, but specifically excluding the two
-- capital cities — Paris and Berlin — which have dedicated key account
-- managers.
--
-- Objective:
-- Produce a report returning each matching customer's:
-- - Customer name
-- - City
-- - Country
-- sorted alphabetically by country, then city.
--
-- First-Principle Technical Takeaways:
-- 1. Why Parentheses Matter (`AND` Runs Before `OR`):
--    In SQL, `AND` is evaluated before `OR`. Without parentheses,
--    `country = 'Germany' OR country = 'France' AND city <> 'Berlin' AND city <> 'Paris'`
--    would be read as `country = 'Germany' OR (country = 'France' AND ...)`,
--    which would wrongly include German customers in Berlin (like
--    `Alfreds Futterkiste`). Wrapping `(country = 'Germany' OR country = 'France')`
--    in parentheses ensures the country check runs first.
--
-- 2. `IN` and `NOT IN` Group Conditions Naturally:
--    `country IN ('Germany', 'France') AND city NOT IN ('Berlin', 'Paris')`
--    groups the countries inside `IN` and the excluded cities inside `NOT IN`.
--    This avoids precedence mistakes and makes the query easier to read.
--
-- 3. Why Exclusions Use `AND` Instead of `OR`:
--    To exclude both cities, a row must not be Berlin **and** must not be
--    Paris (`city <> 'Berlin' AND city <> 'Paris'`). Writing `OR` by mistake
--    (`city <> 'Berlin' OR city <> 'Paris'`) would match every city—because
--    no single city can be both Berlin and Paris at the same time.
--
-- 4. Watch Out for `NULL` with `NOT IN`:
--    If a `NOT IN` list ever contains `NULL`, the whole check turns into
--    `UNKNOWN` and returns **zero rows**. It is safe here because `city` is
--    `NOT NULL` and neither `'Berlin'` nor `'Paris'` is `NULL`. When working
--    with columns or subqueries that may contain `NULL`, use `NOT EXISTS` or
--    filter out `NULL` values first.
--
-- 5. Order of Execution and Sorting (`country ASC, city ASC`):
--    PostgreSQL reads `customers`, filters by country and excluded cities in
--    `WHERE`, selects the three columns, and sorts by `country` (`France`
--    before `Germany`) then `city` A–Z. Adding `, customer_name ASC` keeps
--    the order predictable when a city has more than one customer (like
--    `Nantes`).
--
-- ============================================================================

-- Using IN operator to filter customers based on country 
-- and NOT IN operator to exclude specific cities
SELECT 
	customer_name,
	city,
	country
FROM customers
WHERE country IN ('Germany','France') 
	AND city NOT IN ('Berlin','Paris')
ORDER BY country ASC, city ASC

-- ALTERNATIVE SOLUTION 2 (OR, <> operator)
SELECT 
	customer_name,
	city,
	country
FROM customers
WHERE (country='Germany' OR country='France')
	AND city <> 'Berlin'
	AND city <> 'Paris'
ORDER BY country ASC, city ASC