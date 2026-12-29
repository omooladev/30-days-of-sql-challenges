-- ============================================================================
-- Day 20: Contact Pattern Matching
-- Campaign: #30DaysOfSQL
-- Author: Omosuyi Olawole
-- ============================================================================
--
-- Business Scenario:
-- A sales representative remembers speaking with a customer whose contact
-- person had a first name beginning with "Mar" (e.g., Maria, Martin,
-- Margaret), but cannot recall the full name or company.
--
-- Objective:
-- Search the customer directory for all matching contacts, returning:
-- - Customer ID
-- - Company name (customer name)
-- - Contact name
-- - City
-- - Country
-- sorted alphabetically by contact name.
--
-- First-Principle Technical Takeaways:
-- 1. Order of Execution (`FROM -> WHERE -> SELECT -> ORDER BY`):
--    PostgreSQL reads `customers`, keeps contacts starting with "Mar",
--    picks the five requested columns, and sorts alphabetically by
--    `contact_name`.
--
-- 2. How the `%` Wildcard Works:
--    In `'Mar%'`, the `%` means "any characters after this (or none at
--    all)". So `'Mar%'` matches `Maria`, `Martin`, `Margaret`, and even
--    just `Mar`.
--
-- 3. `ILIKE` vs `LIKE` in PostgreSQL:
--    `ILIKE` ignores upper/lower case, so `'Mar%'` also matches `'mar...'`.
--    `LIKE` is case-sensitive in PostgreSQL and is the standard keyword
--    supported by other SQL databases.
--
-- 4. Putting `%` Only at the End:
--    Because the prompt asks for names *beginning* with `"Mar"`, the `%`
--    only goes at the end. Writing `'%Mar%'` would also match names where
--    `"mar"` appears in the middle or last name (like `Omar`).
--
-- 5. Sorting Text Alphabetically (`ASC`):
--    `ORDER BY contact_name` sorts from A to Z by default. Adding
--    `, customer_id` keeps the order steady if two contacts ever share the
--    exact same name.
--
-- ============================================================================

SELECT 
    customer_id,
    customer_name,
    contact_name,
    city,
    country
FROM customers
WHERE contact_name ILIKE 'Mar%'
ORDER BY contact_name;