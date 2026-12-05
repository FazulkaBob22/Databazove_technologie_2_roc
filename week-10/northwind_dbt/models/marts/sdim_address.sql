SELECT
    ROW_NUMBER() OVER (ORDER BY address)::INT AS address_id,
    address
FROM (
    SELECT DISTINCT
        LEFT(address, 50) AS address
    FROM {{ ref('stg_customers') }}
    WHERE NULLIF(TRIM(address), '') IS NOT NULL
) addresses