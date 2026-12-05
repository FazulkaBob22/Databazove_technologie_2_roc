SELECT
    TO_CHAR(o.order_date, 'YYYYMMDD')::INT AS date_id,
    o.order_date,
    dy.day_id,
    EXTRACT(WEEK FROM o.order_date)::INT AS week,
    EXTRACT(MONTH FROM o.order_date)::INT AS month_id,
    EXTRACT(YEAR FROM o.order_date)::INT AS year,
    EXTRACT(QUARTER FROM o.order_date)::INT AS quarter_id
FROM (
    SELECT DISTINCT order_date
    FROM {{ ref('stg_orders') }}
    WHERE order_date IS NOT NULL
) AS o
JOIN {{ ref('sdim_day') }} dy
  ON dy.day = EXTRACT(DAY FROM o.order_date)::INT
 AND dy.day_of_week = TO_CHAR(o.order_date, 'FMDay')
ORDER BY o.order_date