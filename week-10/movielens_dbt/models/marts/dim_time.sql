SELECT gs.sec AS time_id,
MAKE_TIME(
    (gs.sec / 3600)::INT,
    ((gs.sec % 3600)/60)::INT,
    (gs.sec % 60)::DOUBLE PRECISION
) AS rated_time,
(gs.sec / 3600)::INT AS hour,
    ((gs.sec % 3600) / 60)::INT AS minute,
    (gs.sec % 60)::INT AS second,
    CASE
        WHEN (gs.sec / 3600) < 12 THEN 'Morning'
        WHEN (gs.sec / 3600) < 18 THEN 'Afternoon'
        ELSE 'Evening'
    END AS time_of_day
FROM (
    SELECT DISTINCT
        EXTRACT(HOUR FROM rated_at)::INT * 3600
        + EXTRACT(MINUTE FROM rated_at)::INT * 60
        + FLOOR(EXTRACT(SECOND FROM rated_at))::INT AS sec
    FROM {{ ref('stg_ratings') }}
) AS gs