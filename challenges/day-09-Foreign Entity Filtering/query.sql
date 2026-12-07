-- ============================================================================
-- Day 09: Foreign Entity Filtering
-- Campaign: #30DaysOfSQL
-- Author: Omosuyi Olawole
-- ============================================================================
--
-- Business Scenario:
-- Procurement wants to audit all international suppliers located outside the USA. 

-- Objective:
-- Produce a report that shows each
-- - Supplier's ID
-- - Company name (Supplier name)
-- - City, and
-- - Country — sorted alphabetically by country, then by supplier name.
--
-- First-Principle Technical Takeaways:
-- 1. SQL Runs in a Fixed Order:
--    FROM -> WHERE -> SELECT -> ORDER BY.
--    First it opens the `suppliers` table (`FROM`), then drops rows matching
--    `'USA'` (`WHERE`), then picks the requested columns (`SELECT`), and only
--    at the end sorts the filtered rows (`ORDER BY`). Filtering before sorting
--    means PostgreSQL only sorts the remaining international suppliers.
--
-- 2. `<>` and `!=` Both Mean "Not Equal":
--    `country <> 'USA'` and `country != 'USA'` return the exact same result in
--    PostgreSQL: every row whose `country` is not `'USA'`. `<>` is the ANSI
--    SQL standard operator (portable across all SQL databases), whereas `!=`
--    is a common alias borrowed from languages like C, Python, and JS.
--
-- 3. Comparisons Are Exact and Case-Sensitive:
--    Negation still checks exact text. `'USA'`, `'usa'`, `'U.S.A.'`, and
--    `'USA '` (with a trailing space) are all treated as distinct values, so
--    `country <> 'USA'` would keep `'usa'` unless normalized (for example,
--    `UPPER(TRIM(country)) <> 'USA'`).
--
-- 4. How `NULL` Behaves with `<>` and `!=` (Three-Valued Logic):
--    In SQL, `NULL <> 'USA'` evaluates to `UNKNOWN`, not `TRUE`—so `WHERE`
--    silently skips rows with `NULL`. While `suppliers.country` is `NOT NULL`
--    in this schema, on nullable columns use `country IS DISTINCT FROM 'USA'`
--    (or `country <> 'USA' OR country IS NULL`) when missing values should
--    still appear in the audit.
--
-- 5. Multi-Column Sorting (`ORDER BY country ASC, supplier_name ASC`):
--    PostgreSQL sorts from left to right: first alphabetically by `country`
--    (`ASC` is the default, stated here for clarity), then by `supplier_name`
--    to break ties within the same country. Adding `supplier_id ASC` at the
--    end would guarantee a deterministic order even if two names matched.
--
-- 6. Why Negation (`<>` / `!=`) Usually Triggers a Sequential Scan:
--    Unlike `country = 'USA'`, which narrows down to a small slice of rows,
--    `country <> 'USA'` typically matches most of the table (low selectivity).
--    Even with an index on `country`, PostgreSQL's planner will usually pick a
--    sequential scan because fetching most of a table via an index is slower.
-- ============================================================================


SELECT supplier_id, 
	   supplier_name,
	   city, 
	   country 
FROM suppliers 
WHERE country<>'USA' 
ORDER BY country ASC , supplier_name ASC;

-- ALTERNATIVE SOLUTION (!= operator)
SELECT supplier_id, 
	   supplier_name,
	   city, 
	   country 
FROM suppliers 
WHERE country!='USA' 
ORDER BY country ASC , supplier_name ASC;


