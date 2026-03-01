# dvdrental Customer Value & Revenue Analytics (PostgreSQL)

## Overview

In this project, I explored the PostgreSQL **dvdrental** sample database to analyze customer value, revenue trends, and behavioral patterns using structured SQL queries.

The goal was to simulate a real-world analytics workflow by answering business-driven questions using layered queries, window functions, and segmentation logic.

All queries were written in PostgreSQL and executed using pgAdmin connected to VS Code.

---

## Project Structure

```
sql_projects_dvdrental_clv/
│
├── sql/
│   ├── 01_customer_lifetime_value.sql
│   ├── 02_monthly_revenue_trend.sql
│   ├── 03_revenue_running_total.sql
│   ├── 04_customer_purchase_velocity.sql
│   └── 05_customer_revenue_tiers.sql
│
└── README.md
```

Each SQL file answers a specific business question and builds on intermediate-to-advanced PostgreSQL concepts.

---

## Business Questions & Analysis

### 1. Customer Lifetime Value (CLV)

For each customer, I calculated:
- Total lifetime revenue
- First and last rental date
- Total active days
- Average revenue per active day

This required joining `payment` and `rental`, handling interval calculations properly, and protecting against divide-by-zero scenarios.

---

### 2. Monthly Revenue Trend

I analyzed revenue performance month-over-month by computing:
- Total revenue per month
- Payment count per month
- Average payment amount

This was implemented using `DATE_TRUNC('month', payment_date)` to group transactions into monthly buckets.

---

### 3. Cumulative Revenue Growth

To understand revenue progression over time, I calculated:
- Monthly revenue
- Running total (cumulative revenue)
- Cumulative percentage of total revenue

This involved using window functions such as:
- `SUM(...) OVER (ORDER BY month)`
- `SUM(...) OVER ()`

The layered CTE approach ensured window functions were applied correctly after aggregation.

---

### 4. Customer Purchase Velocity

I measured customer engagement by calculating the average number of days between rentals.

This required:
- Using `LAG()` partitioned by customer
- Calculating event gaps
- Converting intervals into numeric days
- Aggregating the results per customer

---

### 5. Revenue Tier Segmentation

I segmented customers into:
- Top 20%
- Middle 60%
- Bottom 20%

Using `NTILE(5)`, I bucketed customers based on revenue contribution and then calculated:
- Customer count per tier
- Total revenue per tier
- Percentage contribution of each tier to overall revenue

This helped visualize revenue concentration patterns across the customer base.

---

## SQL Concepts Used

Throughout this project, I worked with:

- Aggregations: `SUM`, `COUNT`, `AVG`, `MIN`, `MAX`
- Date functions: `DATE_TRUNC`, interval arithmetic
- Window functions: `SUM() OVER`, `NTILE()`, `LAG()`
- CTEs for query structuring
- Safe division using `NULLIF`
- Numeric casting and rounding for clean metrics

---

## Key Observations

- Revenue distribution shows concentration patterns consistent with the Pareto principle.
- Revenue accumulates steadily month-over-month.
- Customer engagement varies significantly across the base.
- A small segment of customers contributes a disproportionately large share of total revenue.

---

## How to Run

1. Install PostgreSQL.
2. Load the dvdrental sample database.
3. Open pgAdmin → Query Tool.
4. Execute the SQL files inside the `/sql` folder.

---

## Notes

This project was built as a structured SQL practice exercise focused on analytics modeling, segmentation logic, and window function mastery using a normalized relational schema.

The dvdrental dataset is used for educational and portfolio purposes.