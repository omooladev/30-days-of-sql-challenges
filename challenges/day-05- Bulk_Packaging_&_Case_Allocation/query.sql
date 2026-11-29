-- ============================================================================
-- Day 05: Bulk Packaging & Case Allocation
-- Campaign: #30DaysOfSQL
-- Author: Omosuyi Olawole
-- ============================================================================
--
-- Business Scenario:
-- Warehouse operations ships high-turnover items in wholesale cases of 12 units (dozens).
-- 
-- Objective:
-- For each order line item where at least 12 units were ordered, produce a packaging report 
-- showing the order ID, product ID, total quantity ordered, and the number of complete 12-unit cases that can be packed.
-- Only include line items with 12 or more units. Sort by order ID ascending and show the first 10 results.
--
-- First-Principle Technical Takeaways:
-- 1. Integer Division & Truncation (The Quotient):
--    In PostgreSQL, dividing an integer by another integer (`quantity / 12`) yields an
--    integer result by truncating the fractional remainder toward zero.
--    This mathematical behavior naturally computes whole, discrete batches (e.g., complete cases)
--    without requiring an explicit `FLOOR()` function.
--
-- 2. Modulo Operator & Remainder Tracking:
--    By the Division Theorem (Total = Quotient * Divisor + Remainder), any integer division
--    has a counterpart: the modulo operator `%`. While `quantity / 12` calculates full cases,
--    `quantity % 12` isolates the leftover, unpackaged loose units.
--
-- 3. Type Promotion vs. Integer Arithmetic:
--    To obtain a precise decimal quotient instead of an integer, at least one operand must be
--    promoted to a decimal type (e.g., `quantity::numeric / 12` or `quantity / 12.0`).
--
-- 4. Result Pipelining with `ORDER BY` and `LIMIT`:
--    Query execution follows: FROM -> WHERE -> SELECT -> ORDER BY -> LIMIT.
--    `LIMIT 10` evaluates last, constraining the output after rows have been filtered
--    and deterministically sorted by `order_id ASC`.
--
-- 5. In-Memory Projections:
--    Derived metrics (`quantity / 12 AS full_cases`) are computed on the fly in working
--    memory during the projection phase, preserving data integrity without storing redundant state.
-- ============================================================================

SELECT 
    order_id,
    product_id,
    quantity,
    quantity / 12 AS full_cases
FROM order_details
WHERE quantity >= 12
ORDER BY order_id ASC
LIMIT 10;
