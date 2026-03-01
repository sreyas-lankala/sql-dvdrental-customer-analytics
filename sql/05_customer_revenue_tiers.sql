WITH  revenue_per_customer AS (
    SELECT 
        customer_id,
        sum(amount) AS customer_revenue
    FROM payment
    GROUP BY customer_id
), 
bucketed AS (
    SELECT 
        customer_id,
        customer_revenue,
        NTILE(5) OVER(ORDER BY customer_revenue DESC ) AS bucket
    FROM 
    revenue_per_customer
),
tiered AS (
    SELECT customer_id,
        customer_revenue,
        CASE 
            WHEN bucket = 1 THEN 'Top 20%'
            WHEN bucket in (2,3,4) THEN 'Middle 60%'
            WHEN bucket = 5 THEN 'Bottom 20%'
        END AS revenue_tier
    FROM bucketed
), 
tier_summary AS (
    SELECT 
        revenue_tier,
        count(*) AS customer_count,
        sum(customer_revenue) AS total_revenue_in_tier
    FROM tiered
    GROUP BY revenue_tier
)
SELECT 
    revenue_tier,
    customer_count,
    total_revenue_in_tier,
    round(total_revenue_in_tier * 100.0/nullif(sum(total_revenue_in_tier) OVER(),0),2)
    AS pct_of_total_revenue
FROM tier_summary
ORDER BY 
    CASE revenue_tier
        WHEN 'Top 20%' THEN 1
        WHEN 'Middle 60%' THEN 2
        WHEN 'Bottom 20%' THEN 3
    END;
