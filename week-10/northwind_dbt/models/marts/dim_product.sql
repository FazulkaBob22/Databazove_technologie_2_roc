SELECT
    p.product_id,
    LEFT(p.product_name, 50) AS product_name,
    LEFT(p.product_unit, 25) AS product_unit,
    p.supplier_id AS sdim_supplier_supplier_id,
    p.category_id AS sdim_category_category_id
FROM {{ ref('stg_products') }} p
WHERE p.product_id IS NOT NULL
ORDER BY p.product_id