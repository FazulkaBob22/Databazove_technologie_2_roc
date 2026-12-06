WITH ratings AS (
    SELECT
        ROW_NUMBER() OVER (
            ORDER BY rated_at, user_id, ISBN, rating
        )::INT AS rating_id,

        rating,
        ISBN,
        user_id,
        rated_at

    FROM {{ ref('stg_ratings') }}
)

SELECT
    r.rating_id::INT AS rating_id,
    r.rating::DOUBLE PRECISION AS rating,
    r.ISBN::VARCHAR(30) AS ISBN,
    r.user_id::INT AS user_id,
    d.date_id::INT AS date_id,
    t.time_id::INT AS time_id

FROM ratings r

LEFT JOIN {{ ref('dim_date') }} d
    ON r.rated_at::DATE = d.full_date

LEFT JOIN {{ ref('dim_time') }} t
    ON r.rated_at::TIME = t.full_time