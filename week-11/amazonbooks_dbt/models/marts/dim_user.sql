SELECT
    user_id::INT AS user_id,
    first_name::VARCHAR(45) AS first_name,
    last_name::VARCHAR(45) AS last_name,
    age::INT AS age,
    gender::VARCHAR(10) AS gender,
    occupation::VARCHAR(25) AS occupation,
    education::VARCHAR(45) AS education
FROM {{ ref('stg_users') }}