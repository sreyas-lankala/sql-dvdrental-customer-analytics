SELECT 
    date_trunc('month', payment_date) AS month,
    count(*) payment_count,
    sum(amount) AS total_revenue,
    round(avg(amount),2) AS avg_payment_amount
    FROM payment
    GROUP BY month
    ORDER BY month ASC;
