-- ============================================================================
-- Day 14: Strict Multi-Condition Inventory Search
-- Campaign: #30DaysOfSQL
-- Author: Omosuyi Olawole
-- ============================================================================
--
-- Business Scenario:
-- Beverage inventory supervisors need a focused stock view.
-- Retrieve all catalog products that belong to Category 1 (Beverages) AND
-- are priced inclusively between $15.00 and $25.00.
--
-- Objective:
-- Produce a report showing each qualifying product's:
-- - Product ID
-- - Product name
-- - Category ID
-- - Price
-- sorted by price ascending.
--
-- First-Principle Technical Takeaways:
-- 1. Order of Execution (`FROM -> WHERE -> SELECT -> ORDER BY`):
--    PostgreSQL first reads `products`, keeps only rows that pass the `WHERE`
--    filter, picks the four requested columns, and finally sorts the matching
--    beverages by price from lowest to highest.
--
-- 2. How `AND` Works:
--    Every condition joined by `AND` must be true for a row to show up.
--    Because `category_id` and `price` cannot be `NULL`, every row is clearly
--    either kept or dropped.
--
-- 3. `BETWEEN` Includes Both Ends:
--    `price BETWEEN 15.00 AND 25.00` means the same thing as
--    `price >= 15.00 AND price <= 25.00`—both `15.00` and `25.00` are included
--    (for example, `Outback Lager` at `15.00` qualifies). Always put the
--    smaller number first (`BETWEEN 25.00 AND 15.00` returns nothing).
--
-- 4. Exact Money Checks with `NUMERIC(10, 2)`:
--    `products.price` uses `NUMERIC(10, 2)` instead of a floating-point type.
--    This keeps exact decimal values so checks at `15.00` and `25.00` never
--    miss due to rounding errors.
--
-- 5. Sorting (`ASC`) and Tied Prices:
--    `ORDER BY price ASC` (`ASC` is the default) sorts from cheapest to most
--    expensive. Four matching drinks tie at `18.00` (`Chais`, `Steeleye Stout`,
--    `Chartreuse verte`, `Lakkalikööri`), so their order among each other is
--    not guaranteed unless you add a tie-breaker like `, product_id ASC`.
--
-- 6. Index-Friendly Filtering:
--    Both conditions compare the raw columns directly without wrapping them in
--    functions. On a large table, a combined index on `(category_id, price)`
--    can jump straight to Category 1 and read prices from `15.00` to `25.00`
--    in order (though on this 77-row table a full scan is faster).
--
-- ============================================================================

-- SOLUTION 1 (BETWEEN operator)
SELECT 
	product_id,
	product_name,
	category_id,
	price
FROM products
WHERE category_id=1 
    AND price BETWEEN 15.00 AND 25.00
ORDER BY price ASC;

-- ALTERNATIVE SOLUTION 2 (>= and <= operators)
SELECT 
	product_id,
	product_name,
	category_id,
	price
FROM products
WHERE category_id=1 
    AND price >= 15.00 
    AND price <= 25.00
ORDER BY price ASC;