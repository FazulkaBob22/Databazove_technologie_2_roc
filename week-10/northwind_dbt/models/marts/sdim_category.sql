SELECT category_id, LEFT(category_name, 25) AS category_name
FROM {{ ref('stg_categories') }}
WHERE category_id IS NOT NULL
ORDER BY category_id