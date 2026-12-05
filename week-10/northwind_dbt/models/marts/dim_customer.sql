SELECT
    c.customer_id,
    LEFT(c.customer_name, 50) AS customer_name,
    a.address_id AS sdim_address_address_id,
    ci.city_id AS sdim_city_city_id,
    co.country_id AS sdim_country_country_id
FROM {{ ref('stg_customers') }} c
LEFT JOIN {{ ref('sdim_address') }} a
       ON a.address = LEFT(c.address, 50)
LEFT JOIN {{ ref('sdim_city') }} ci
       ON ci.city = LEFT(c.city, 20)
LEFT JOIN {{ ref('sdim_country') }} co
       ON co.country = LEFT(c.country, 15)
WHERE c.customer_id IS NOT NULL
ORDER BY c.customer_id