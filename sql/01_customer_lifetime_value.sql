SELECT
 p.customer_id, 
 SUM(p.amount) AS total_revenue,
 MIN(r.rental_date) AS first_rental_date,
 MAX(r.rental_date) AS last_rental_date,
 ROUND(EXTRACT(epoch FROM (MAX(r.rental_date) - MIN(r.rental_date)))/86400.0,2) AS active_days,
 ROUND(SUM(p.amount)/NULLIF(EXTRACT(EPOCH FROM (MAX(r.rental_date) - MIN(r.rental_date))) / 86400.0, 0),2) AS avg_revenue_per_active_day
FROM payment p
JOIN rental r  USING(rental_id)
GROUP BY p.customer_id
ORDER BY total_revenue DESC;