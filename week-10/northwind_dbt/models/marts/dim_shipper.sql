SELECT shipper_id, LEFT(shipper_name, 50) AS shipper_name
FROM {{ ref('stg_shippers') }}
WHERE shipper_id IS NOT NULL
ORDER BY shipper_id