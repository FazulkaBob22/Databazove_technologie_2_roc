SELECT
    ROW_NUMBER() OVER (ORDER BY city)::INT AS city_id,
    city
FROM (
    SELECT DISTINCT
        LEFT(city, 20) AS city
    FROM {{ ref('stg_customers') }}
    WHERE NULLIF(TRIM(city), '') IS NOT NULL
) cities