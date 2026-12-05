SELECT
    ROW_NUMBER() OVER (ORDER BY country)::INT AS country_id,
    country
FROM (
    SELECT DISTINCT LEFT(country, 15) AS country
    FROM {{ ref('stg_customers') }}
    WHERE NULLIF(TRIM(country), '') IS NOT NULL
) cities