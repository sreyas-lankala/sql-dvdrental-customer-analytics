WITH rental_gaps AS (
    SELECT 
        customer_id,
        rental_date,
        LAG(rental_date) OVER(PARTITION BY customer_id ORDER BY rental_date) AS prev_rental_date 
    FROM rental
)
SELECT 
    customer_id,
    round(avg(extract(epoch FROM (rental_date - prev_rental_date))/86400 ),2) AS avg_days_between_rentals,
    count(prev_rental_date) AS total_rentals
FROM rental_gaps
GROUP BY customer_id;