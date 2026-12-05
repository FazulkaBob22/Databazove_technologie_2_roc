SELECT
    employee_id,
    LEFT(last_name, 15) AS last_name,
    LEFT(first_name, 15) AS first_name
FROM {{ ref('stg_employees') }}
WHERE employee_id IS NOT NULL
ORDER BY employee_id