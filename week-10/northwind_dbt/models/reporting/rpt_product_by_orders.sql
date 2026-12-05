SELECT dp.product_name, COUNT(DISTINCT f.order_id) AS sales
FROM {{ ref('fact_order') }} f
JOIN {{ ref('dim_product') }} dp ON f.product_id = dp.product_id
GROUP BY dp.product_name
HAVING COUNT(DISTINCT f.order_id) > 2
ORDER BY sales DESC