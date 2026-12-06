SELECT f.rating_id, f.user_id
FROM {{ ref('fact_rating') }} f
LEFT JOIN {{ ref('dim_user') }} u
    ON f.user_id = u.user_id
WHERE u.user_id IS NULL