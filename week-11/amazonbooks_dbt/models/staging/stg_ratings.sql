SELECT
    TRIM(ISBN)::VARCHAR(30) AS ISBN,
    TRIM(UserID)::INT AS user_id,
    TRIM(rating)::DOUBLE PRECISION AS rating,
    TRIM(datetime)::TIMESTAMP AS rated_at
FROM {{ source('bronze', 'ratings') }}