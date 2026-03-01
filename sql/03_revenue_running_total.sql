WITH monthly AS (
SELECT 
    date_trunc('month', payment_date) AS month,
    sum(amount) AS monthly_revenue
FROM payment
GROUP BY 1
)
SELECT
    month,
    monthly_revenue,
SUM(monthly_revenue) OVER(ORDER BY month) AS cumulative_revenue,
ROUND((SUM(monthly_revenue) OVER(ORDER BY month)) * 100.0/nullif(sum(monthly_revenue) OVER(),0),2) AS cumulative_pct_of_total
FROM monthly
ORDER BY month;
