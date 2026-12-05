SELECT
    supplier_id,
    LEFT(supplier_name, 50) AS supplier_name,
    LEFT(address, 50) AS address,
    LEFT(city, 50) AS city,
    LEFT(country, 15) AS country
FROM {{ ref('stg_suppliers') }}
WHERE supplier_id IS NOT NULL
ORDER BY supplier_id