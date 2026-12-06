SELECT DISTINCT
    TO_CHAR(rated_at::DATE, 'YYYYMMDD')::INT AS date_id,
    rated_at::DATE AS full_date,
    EXTRACT(DAY FROM rated_at)::INT AS day,
    TO_CHAR(rated_at, 'FMDay')::VARCHAR(15) AS day_of_week,
    EXTRACT(MONTH FROM rated_at)::INT AS month,
    TO_CHAR(rated_at, 'FMMonth')::VARCHAR(20) AS month_name,
    EXTRACT(QUARTER FROM rated_at)::INT AS quarter,
    EXTRACT(YEAR FROM rated_at)::INT AS year
FROM {{ ref('stg_ratings') }}
WHERE rated_at IS NOT NULL