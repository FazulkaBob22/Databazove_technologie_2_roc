{{ config(
    indexes=[
        {'columns': ['order_id']},
        {'columns': ['date_id']},
        {'columns': ['employee_id']},
        {'columns': ['shipper_id']},
        {'columns': ['product_id']},
        {'columns': ['customer_id']}
    ]
) }}

SELECT
    od.order_detail_id,
    o.order_id,
    od.quantity,
    p.price,
    CASE
        WHEN o.order_date IS NOT NULL
        THEN TO_CHAR(o.order_date, 'YYYYMMDD')::INT
        ELSE NULL
    END AS date_id,
    o.employee_id,
    o.shipper_id,
    od.product_id,
    o.customer_id
FROM {{ ref('stg_orderdetails') }} od
JOIN {{ ref('stg_orders') }} o
  ON o.order_id = od.order_id
LEFT JOIN {{ ref('stg_products') }} p
  ON p.product_id = od.product_id
WHERE od.order_detail_id IS NOT NULL
ORDER BY od.order_detail_id