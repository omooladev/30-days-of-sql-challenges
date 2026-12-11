-- ============================================================================
-- Day 11: Low-Volume Order Detail Warning 
-- Campaign: #30DaysOfSQL
-- Author: Omosuyi Olawole
-- ============================================================================
--
-- Business Scenario:
-- To identify sample or test purchases, 
-- fulfillment wants to review all order line items where 
-- the customer bought
-- fewer than 5 units. 

-- Objective:
-- Produce a report that shows each line's 
-- - detail ID
-- - order ID
-- - product ID
-- - quantity
-- sorted by quantity ascending, then by order ID ascending.


--
-- First-Principle Technical Takeaways:
-- 1. Execution Order (`FROM -> WHERE -> SELECT -> ORDER BY`):
--    PostgreSQL first reads `order_details`, keeps only rows where
--    `quantity < 5`, selects the four requested columns, and finally sorts the
--    matching rows.
--
-- 2. Strict Less-Than (`<`) vs. Inclusive (`<=`):
--    `quantity < 5` excludes `5` and matches only `1, 2, 3, 4` (since
--    `01_schema.sql` requires `quantity > 0`). Use `quantity <= 5` if 5 units
--    should also be included.
--
-- 3. Whole-Number Column (`INTEGER NOT NULL`):
--    `order_details.quantity` is defined as `INTEGER NOT NULL`, so `< 5`
--    compares exact whole numbers without decimal rounding or `NULL` values.
--
-- 4. Multi-Column Sorting (Tie-Breaking):
--    `ORDER BY quantity ASC, order_id ASC` sorts by `quantity` from lowest to
--    highest first, then uses `order_id` from lowest to highest to break ties
--    when multiple rows have the same quantity.
-- ============================================================================


SELECT 
	order_detail_id, 
	order_id, 
	product_id, 
	quantity
FROM order_details
WHERE quantity < 5
ORDER BY quantity ASC,order_id ASC;
