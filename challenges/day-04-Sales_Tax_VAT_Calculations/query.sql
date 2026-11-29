-- ============================================================================
-- Day 04: Sales Tax / VAT Calculations
-- Campaign: #30DaysOfSQL
-- Author: Omosuyi Olawole
-- ============================================================================
--
-- Business Scenario:
-- Finance must calculate a 7.5% Value Added Tax (VAT) on all products in Category 1 (Beverages). 
-- 
-- Objective:
-- Produce a tax report showing each product's name, its net (pre-tax) price, 
-- the exact VAT amount rounded to 2 decimal places, and the gross price inclusive of VAT — also rounded to 2 decimal places. 
-- Sort by gross price ascending.
--
-- First-Principle Technical Takeaways:
-- 1. Logical Query Processing Order:
--    Execution follows: FROM -> WHERE -> SELECT -> ORDER BY.
--    Column aliases defined in SELECT (e.g., gross_price) are not visible to WHERE,
--    but are accessible to ORDER BY because sorting evaluates after projection.
--
-- 2. In-Memory Projections (On-The-Fly Calculations):
--    Derived columns (vat_amount, gross_price) are computed dynamically in working
--    memory during query execution without altering disk state or persisting changes.
--
-- 3. Scalar Functions vs. Aggregates:
--    ROUND() is a scalar (row-level) function, not an aggregate function.
--    It accepts a target number and decimal scale (e.g., ROUND(value, 2)). Omitting
--    the scale defaults to 0 decimal places (rounding to nearest integer).
--
-- 4. Arithmetic Precedence & Factorization:
--    Multiplication takes precedence over addition. Calculating gross price as
--    `price * 1.075` simplifies the expression while preserving arithmetic correctness.
-- ============================================================================

SELECT 
    product_name, 
    price AS net_price,
    ROUND(price * 0.075, 2) AS vat_amount,
    ROUND(price * 1.075, 2) AS gross_price
FROM products
WHERE category_id = 1
ORDER BY gross_price ASC;
