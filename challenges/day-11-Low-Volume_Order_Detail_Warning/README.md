# Day 11: Low-Volume Order Detail Warning

> **Campaign**: `#30DaysOfSQL`

---

## 📌 Business Scenario

To identify sample or test purchases, fulfillment wants to review all order line items where the customer bought
**fewer than 5 units**. Return each line's detail ID, order ID, product ID, and quantity — sorted by quantity ascending, then by order ID ascending.

---

## 💡 Solution

👉 **[`query.sql`](./query.sql)**
