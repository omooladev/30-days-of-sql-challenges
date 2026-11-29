# Day 05:  Bulk Packaging & Case Allocation

> **Campaign**: `#30DaysOfSQL`

---

## 📌 Business Scenario

Warehouse operations ships high-turnover items in wholesale cases of **12 units (dozens)**.

For each order line item where at least 12 units were ordered, produce a packaging report 
showing the order ID, product ID, total quantity ordered, and the number of **complete 12-unit cases** that can be packed.
Only include line items with 12 or more units. Sort by order ID ascending and show the first 10 results.

---

## 💡 Solution & Technical Walkthrough

👉 **[`query.sql`](./query.sql)**
