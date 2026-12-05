SELECT
    ROW_NUMBER() OVER (ORDER BY d.day, d.day_of_week)::INT AS day_id,
    d.day,
    d.day_of_week
FROM (
    SELECT DISTINCT
        EXTRACT(DAY FROM order_date)::INT AS day,
        TO_CHAR(order_date, 'FMDay') AS day_of_week
    FROM {{ ref('stg_orders') }}
    WHERE order_date IS NOT NULL
) AS d