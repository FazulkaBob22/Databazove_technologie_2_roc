SELECT DISTINCT
    TO_CHAR(rated_at, 'HH24MISS')::INT AS time_id,
    rated_at::TIME AS full_time,
    EXTRACT(HOUR FROM rated_at)::INT AS hour,
    EXTRACT(MINUTE FROM rated_at)::INT AS minute,
    EXTRACT(SECOND FROM rated_at)::INT AS second,

    CASE
        WHEN EXTRACT(HOUR FROM rated_at) BETWEEN 0 AND 5
            THEN 'Night'
        WHEN EXTRACT(HOUR FROM rated_at) BETWEEN 6 AND 11
            THEN 'Morning'
        WHEN EXTRACT(HOUR FROM rated_at) BETWEEN 12 AND 17
            THEN 'Afternoon'
        ELSE 'Evening'
    END::VARCHAR(20) AS time_of_day

FROM {{ ref('stg_ratings') }}
WHERE rated_at IS NOT NULL