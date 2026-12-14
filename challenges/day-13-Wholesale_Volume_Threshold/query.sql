-- ============================================================================
-- Day 13: Wholesale Volume Threshold
-- Campaign: #30DaysOfSQL
-- Author: Omosuyi Olawole
-- ============================================================================
--
-- Business Scenario:
-- Wholesale accounts qualify for bulk logistics handling when an individual
-- order line item contains 30 or more units.
--
-- Objective:
-- Produce a report listing every qualifying line item with:
-- - Order ID
-- - Product name
-- - Quantity ordered
-- sorted by quantity descending.
--
-- First-Principle Technical Takeaways:
-- 1. Logical Execution Order (`FROM / JOIN -> WHERE -> SELECT -> ORDER BY`):
--    Logically, PostgreSQL pairs `order_details` (`o`) with `products` (`p`)
--    via `INNER JOIN`, filters for `o.quantity >= 30`, projects the three
--    requested columns, and sorts by `o.quantity DESC`. Physically, the
--    query planner can push `o.quantity >= 30` down before the join so only
--    qualifying line items are matched against `products`.
--
-- 2. Normalized Lookup via `INNER JOIN` (Preserving Line-Item Grain):
--    `order_details` holds `order_id`, `product_id`, and `quantity`, while
--    `products` holds `product_name`. Because `order_details.product_id` is
--    `NOT NULL` and references `products(product_id)` (a primary key), every
--    line item maps to exactly one product—so `INNER JOIN` neither drops
--    valid rows nor duplicates them.
--
-- 3. Inclusive Boundary (`>=`) on an `INTEGER NOT NULL` Column:
--    "30 or more units" requires `o.quantity >= 30`; using `>` would omit
--    line items of exactly 30 units. Since `quantity` is defined as
--    `INTEGER NOT NULL` (`CHECK (quantity > 0)`), the comparison evaluates
--    exact whole numbers with no `NULL` three-valued logic or rounding drift.
--
-- 4. Line-Item Grain vs. Order-Level Aggregation:
--    The requirement evaluates each individual order line item rather than
--    the combined quantity across an entire order, so no `GROUP BY` is
--    needed. A single `order_id` can appear multiple times if several
--    distinct products on that order each have `quantity >= 30`.
--
-- 5. Descending Sort (`DESC`) and Tie-Breaking:
--    `ORDER BY o.quantity DESC` surfaces the largest wholesale line items
--    first. Rows with identical `quantity` values have no guaranteed order
--    unless a tie-breaker (such as `, o.order_id ASC, p.product_name ASC`)
--    is included.
--
-- 6. Qualified Column References with Table Aliases (`o`, `p`):
--    Prefixing columns (`o.order_id`, `p.product_name`, `o.quantity`) makes
--    column ownership explicit and avoids ambiguity across joined tables
--    (for example, both tables share `product_id` and `created_at`). Using
--    `od` for `order_details` is also helpful if `orders` (`o`) is joined
--    later.
--
-- ============================================================================

SELECT 
	o.order_id,
	p.product_name,
	o.quantity
FROM order_details AS o
INNER JOIN products AS p
ON p.product_id=o.product_id
WHERE o.quantity >= 30
ORDER BY o.quantity DESC



