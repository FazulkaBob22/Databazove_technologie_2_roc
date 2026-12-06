SELECT rating_id, date_id, time_id
FROM {{ ref('fact_rating') }}
WHERE date_id IS NULL
   OR time_id IS NULL