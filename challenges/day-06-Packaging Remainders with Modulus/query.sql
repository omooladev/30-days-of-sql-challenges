-- ============================================================================
-- Day 06: Packaging Remainders with Modulus
-- Campaign: #30DaysOfSQL
-- Author: Omosuyi Olawole
-- ============================================================================
--
-- Business Scenario:
-- Continuing from day-05- Bulk_Packaging_&_Case_Allocation,
-- a warehouse ships high-turnover items in wholesale cases of 12 units (dozens).
--
-- Objective:
-- For each order line item where at least 12 units were ordered, generate a packaging report showing:
-- Order ID, Product ID, Total quantity ordered, Number of complete 12-unit cases that can be packed,
-- Number of loose units remaining after packing the complete cases.
--
-- Only include line items with 12 or more units ordered. Sort the results by quantity ordered
-- in descending order and return the top 10 results. Each complete case contains 12 units.
-- Any remaining units that cannot fill another complete case must be packed separately as loose goods.
--
-- First-Principle Technical Takeaways:
-- 1. Modulus Operator & Conservation Invariant (`/` and `%` Coupling):
--    The modulus operator (`%`) returns the remainder of integer division.
--    By the Division Theorem, integer division and modulo are complementary halves
--    of the same operation: `quantity = (quantity / 12) * 12 + (quantity % 12)`.
--    Every unit ordered is conserved between `full_cases * 12` and `loose_units`.
--
-- 2. Remainder Bounds & Zero-Remainder Semantics:
--    For any non-negative integer `quantity` and divisor `12`, `quantity % 12` is
--    strictly bounded in `[0, 11]`. A remainder of `0` signals exact divisibility
--    (no loose units needed), while `1-11` identifies partial-case remainder goods.
--
-- 3. PostgreSQL Remainder Semantics (Truncated Division & Type Rules):
--    In PostgreSQL, `%` (and `MOD(a, b)`) uses truncated division: the quotient
--    truncates toward zero, so a negative dividend produces a negative remainder
--    (e.g., `-13 % 12 = -1`, unlike floored modulo in Python). `%` supports exact
--    integer and `numeric` types (not `real`/`double precision`), and `% 0` raises
--    a division-by-zero error.
--
-- 4. Top-N Sorting (`ORDER BY ... DESC LIMIT 10`) & Tie Non-Determinism:
--    PostgreSQL can optimize `ORDER BY quantity DESC LIMIT 10` with a bounded
--    Top-N heapsort rather than sorting the entire filtered set. However, sorting
--    solely by `quantity DESC` is non-deterministic when quantities tie; in
--    production, append a unique tie-breaker (e.g., `order_id ASC, product_id ASC`).
--
-- 5. Boundary Inclusivity (`>=` vs. `>`):
--    Requirements stated as "at least 12" or "12 or more" require `>= 12`.
--    Using `>` introduces an off-by-one bug that drops exact single-case orders
--    (`quantity = 12`, where `full_cases = 1` and `loose_units = 0`).
-- ============================================================================

SELECT
    order_id,
    product_id,
    quantity,
    quantity / 12 AS full_cases,
    quantity % 12 AS loose_units
FROM order_details
WHERE quantity >= 12
ORDER BY quantity DESC
LIMIT 10;
