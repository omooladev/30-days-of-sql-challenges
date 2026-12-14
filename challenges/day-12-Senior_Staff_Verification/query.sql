-- ============================================================================
-- Day 12: Senior Staff Verification
-- Campaign: #30DaysOfSQL
-- Author: Omosuyi Olawole
-- ============================================================================
--
-- Business Scenario:
-- HR is calculating retirement and pension vesting eligibility dates.
-- Find all employees born on or before December 31, 1960.
--
-- Objective:
-- Produce a report that shows each employee's:
-- - Employee ID
-- - First name
-- - Last name
-- - Date of birth
-- sorted from the oldest employee to the most recent.
--
-- First-Principle Technical Takeaways:
-- 1. Execution Order (`FROM -> WHERE -> SELECT -> ORDER BY`):
--    PostgreSQL first reads `employees`, keeps only rows where
--    `birth_date <= '1960-12-31'`, selects the four requested columns, and
--    finally sorts only the qualifying rows.
--
-- 2. Inclusive Boundary (`<=`) vs. Strict (`<`):
--    "On or before December 31, 1960" requires `<= '1960-12-31'`. Using `<`
--    would wrongly exclude anyone born on `'1960-12-31'` itself.
--
-- 3. Why `ASC` Means Oldest First for Dates:
--    Earlier calendar dates have smaller chronological values, so
--    `ORDER BY birth_date ASC` (`ASC` is the default when omitted) orders from
--    the oldest employee (`1928-09-19`) to the most recent qualifying birth
--    date (`1960-05-29`). Adding a tie-breaker such as `employee_id ASC`
--    ensures deterministic ordering when two employees share the same birth
--    date.
--
-- 4. `DATE NOT NULL` and ISO-8601 Literals (`YYYY-MM-DD`):
--    `employees.birth_date` is defined as `DATE NOT NULL`, so there is no
--    time-of-day component or `NULL` three-valued logic to handle. Writing
--    `'1960-12-31'` in ISO-8601 format (`YYYY-MM-DD`, or explicitly
--    `DATE '1960-12-31'`) parses unambiguously regardless of `DateStyle`.
--    (On a `TIMESTAMP` column, `<= '1960-12-31'` would only match midnight
--    and miss later times on December 31.)
--
-- 5. Sargable Range Predicates vs. Wrapping Columns in Functions:
--    `birth_date <= '1960-12-31'` compares the raw column directly, so on a
--    large table a B-tree index on `birth_date` can perform a range scan.
--    Writing `EXTRACT(YEAR FROM birth_date) <= 1960` prevents using a plain
--    index on `birth_date` (though on this 10-row table PostgreSQL chooses a
--    sequential scan regardless).
--
-- ============================================================================

SELECT employee_id,
	   first_name,
	   last_name,
	   birth_date
FROM employees
WHERE birth_date<='1960-12-31'
ORDER BY birth_date ASC;