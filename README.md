# 📊 Funnel Analysis using SQL

## 🧠 Project Overview

This project analyzes the user funnel using SQL to understand how customers move from initial engagement to repeat purchases.

---

## 🎯 Objective

To measure user behavior across different funnel stages and identify:

* Conversion Rate
* Retention Rate
* Drop-off Points

---

## ⚙️ Funnel Definition

Since event-level data is not available, the funnel is simulated as:

1. **Total Customers** → All users
2. **Purchasing Customers** → Users who made at least one purchase
3. **Repeat Customers** → Users with more than one purchase

---

## 📂 Dataset Used

### 1. `sales.customers`

* `customerid`

### 2. `sales.orders`

* `customerid`
* `orderid`
* `sales`

---

## 📈 Key Metrics

### 🔹 Conversion Rate

Percentage of users who made a purchase.

### 🔹 Retention Rate

Percentage of users who made repeat purchases.

### 🔹 Drop-Off

Users who did not convert into paying customers.

---

## 🔍 Analysis Performed

* Total users count
* Purchasing users count
* Repeat users identification
* Conversion rate calculation
* Retention rate calculation
* Drop-off analysis
* High-value customer identification

---

## 💡 Key Insights

* Funnel helps identify where users drop off
* Conversion rate indicates product effectiveness
* Repeat users indicate strong retention
* High-order users contribute significantly to revenue

---

## 🛠 Tools Used

* SQL Server (SSMS)

---

## 🚀 How to Run

1. Open SQL Server Management Studio (SSMS)
2. Load tables: `sales.customers`, `sales.orders`
3. Run queries from `funnel_analysis.sql`

---

## 📌 Conclusion

This project demonstrates how SQL can be used to analyze user funnels and generate actionable business insights for improving product performance.

---

## ⭐ Future Improvements

* Add cohort analysis
* Include time-based funnel tracking
* Visualize using Power BI

---
