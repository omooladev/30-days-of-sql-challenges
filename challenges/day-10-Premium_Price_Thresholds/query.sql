-- ============================================================================
-- Day 10: Premium Price Thresholds
-- Campaign: #30DaysOfSQL
-- Author: Omosuyi Olawole
-- ============================================================================
--
-- Business Scenario:
-- Merchandising needs to identify all high-end, premium 
-- catalog items with a retail price 
-- strictly greater than $50.00. 
-- The marketing team wants to create a report 
-- that lists all products 

-- Objective:
-- Produce a report that shows each
-- - Product's ID
-- - Product name
-- - Category ID
-- - Price
-- -sorted from most expensive to least expensive. 

--
-- First-Principle Technical Takeaways:
-- 1. SQL Runs in a Fixed Order:
--    FROM -> WHERE -> SELECT -> ORDER BY.
--    First PostgreSQL reads the `products` table (`FROM`), then keeps only
--    rows whose `price` is above `50.00` (`WHERE`), then picks the requested
--    columns (`SELECT`), and finally sorts the filtered rows (`ORDER BY`).
--    Filtering before sorting means only the qualifying premium products are
--    sorted.
--
-- 2. Strict (`>`) vs. Inclusive (`>=`) Thresholds:
--    `price > 50.00` enforces a strict threshold: a product priced at exactly
--    `50.00` is excluded. If `$50.00` itself should count as premium, you must
--    use `price >= 50.00`. Getting the boundary operator right avoids subtle
--    off-by-one discrepancies in business reports.
--
-- 3. Exact Decimal Comparisons with `NUMERIC(10, 2)`:
--    In `01_schema.sql`, `products.price` is typed as `NUMERIC(10, 2)` rather
--    than `FLOAT` or `REAL`. Because `NUMERIC` stores exact base-10 decimals,
--    comparing `price > 50.00` avoids binary floating-point rounding drift
--    around the threshold.
--
-- 4. How `NULL` Behaves with `>` (Three-Valued Logic):
--    In SQL, `NULL > 50.00` evaluates to `UNKNOWN`, not `TRUE`, so `WHERE`
--    silently skips rows with `NULL`. While `products.price` is `NOT NULL`
--    (with `CHECK (price >= 0)`) in this schema, on nullable columns use
--    `OR price IS NULL` when unpriced items must still be surfaced.
--
-- 5. Descending Sort (`DESC`) and Tie-Breaking:
--    `ORDER BY price DESC` ranks results from most expensive to least
--    expensive (`ASC` is the default when omitted). When multiple products
--    share the same `price`, their order among ties is arbitrary unless you
--    add a tie-breaker such as `ORDER BY price DESC, product_id ASC`.
--
-- 6. Range Predicates and Index Selectivity:
--    `price > 50.00` is a sargable range predicate: on a large table, a B-tree
--    index on `price` can jump to the threshold and read entries in reverse
--    (`DESC`) order. On small tables (like 77 products here) or when most rows
--    exceed the threshold, PostgreSQL's planner will prefer a sequential scan.
-- ============================================================================


SELECT 
	product_id,
	product_name,
	category_id,
	price
FROM products
WHERE price > 50.00
ORDER BY price DESC;
