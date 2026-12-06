SELECT
    TRIM(educationId)::INT AS education_id,
    TRIM(name)::VARCHAR(45) AS education
FROM {{ source('bronze', 'education_levels') }}