-- ============================================================================
-- Day 17: Negative Category Exclusion
-- Campaign: #30DaysOfSQL
-- Author: Omosuyi Olawole
-- ============================================================================
--
-- Business Scenario:
-- A food distributor is looking for affordable mid-range products to add to
-- a promotional bundle. They want all catalog items priced below $12.00 that
-- belong to neither Category 1 (Beverages) nor Category 8 (Seafood).
--
-- Objective:
-- Return each matching product's:
-- - Product name
-- - Category ID
-- - Price
-- sorted by price ascending.
--
-- First-Principle Technical Takeaways:
-- 1. Order of Execution (`FROM -> WHERE -> SELECT -> ORDER BY`):
--    PostgreSQL reads `products`, removes rows that fail the `WHERE` filter,
--    picks the three requested columns, and finally sorts by price from
--    lowest to highest.
--
-- 2. Skipping Multiple Categories with `NOT IN`:
--    `category_id NOT IN (1, 8)` skips both Beverages (1) and Seafood (8) in
--    one short check. It means the same thing as
--    `category_id <> 1 AND category_id <> 8`, just easier to read.
--
-- 3. Strict `<` vs `<=` Price Limit:
--    "Below $12.00" means `price < 12.00`, so a product costing exactly $12.00
--    is left out. Using `<=` by mistake would include $12.00 items.
--
-- 4. Watch Out for `NULL` with `NOT IN`:
--    If a `NOT IN` list ever contains `NULL`, it returns zero rows. It is
--    safe here because `category_id` is `NOT NULL` and the list only has
--    `1` and `8`.
--
-- 5. Default Sort Order (`ASC`):
--    `ORDER BY price` sorts from cheapest to most expensive by default
--    (`ASC`). If two products share the same price, adding `, product_name`
--    keeps their order predictable.
--
-- ============================================================================

SELECT 
    product_name, 
    category_id, 
    price
FROM products
WHERE category_id NOT IN (1,8) 
    AND price < 12.00
ORDER BY price;