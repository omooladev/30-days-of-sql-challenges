# Day 06: Packaging Remainders with Modulus

> **Campaign**: `#30DaysOfSQL`

---

## 📌 Business Scenario

Continuing from [Exercise 1.5](../day-05-%20Bulk_Packaging_&_Case_Allocation/README.md), a warehouse ships high-turnover items in wholesale cases of 12 units (dozens).

For each order line item where at least 12 units were ordered, generate a packaging report showing:

Order ID, Product ID, Total quantity ordered, Number of complete 12-unit cases that can be packed, Number of loose units remaining after packing the complete cases.

Only include line items with 12 or more units ordered.Sort the results by quantity ordered in descending order and return the top 10 results. Each complete case contains 12 units. Any remaining units that cannot fill another complete case must be packed separately as loose goods.

---

## 💡 Solution & Technical Walkthrough

👉 **[`query.sql`](./query.sql)**
