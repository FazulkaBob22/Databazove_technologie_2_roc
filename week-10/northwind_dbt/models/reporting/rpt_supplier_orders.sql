SELECT ds.supplier_name, COUNT(f.order_id) AS sales
FROM {{ ref('fact_order') }} f
JOIN {{ ref('dim_product') }} dp ON f.product_id = dp.product_id
JOIN {{ ref('sdim_supplier')}} ds ON dp.sdim_supplier_supplier_id = ds.supplier_id
GROUP BY ds.supplier_name
HAVING COUNT(f.order_id) > 2
ORDER BY sales DESC