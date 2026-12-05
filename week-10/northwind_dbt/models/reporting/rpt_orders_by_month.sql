SELECT DATE_TRUNC('month', dd.Order_date) AS month, COUNT(f.order_id) AS sales
FROM {{ ref('fact_order') }} f
JOIN {{ ref('dim_date') }} dd ON f.date_id = dd.date_id
GROUP BY month