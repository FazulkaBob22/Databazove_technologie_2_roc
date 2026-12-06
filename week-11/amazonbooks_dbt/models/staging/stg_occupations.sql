SELECT
    TRIM(occupationId)::INT AS occupation_id,
    TRIM(name)::VARCHAR(25) AS occupation
FROM {{ source('bronze', 'occupations') }}