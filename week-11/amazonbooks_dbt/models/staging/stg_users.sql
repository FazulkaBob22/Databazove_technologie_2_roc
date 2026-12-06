SELECT
    TRIM(u.UserID)::INT AS user_id,
    TRIM(u.fName)::VARCHAR(45) AS first_name,
    TRIM(u.lName)::VARCHAR(45) AS last_name,
    NULLIF(TRIM(u.age), '')::INT AS age,
    TRIM(u.gender)::VARCHAR(10) AS gender,
    TRIM(o.name)::VARCHAR(25) AS occupation,
    TRIM(e.name)::VARCHAR(45) AS education
FROM {{ source('bronze', 'users') }} u
LEFT JOIN {{ source('bronze', 'occupations') }} o
    ON NULLIF(TRIM(u.occupationId), '')::INT =
       NULLIF(TRIM(o.occupationId), '')::INT
LEFT JOIN {{ source('bronze', 'education_levels') }} e
    ON NULLIF(TRIM(u.educationId), '')::INT =
       NULLIF(TRIM(e.educationId), '')::INT