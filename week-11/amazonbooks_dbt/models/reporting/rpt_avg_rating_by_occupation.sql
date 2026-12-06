SELECT
    u.occupation,
    ROUND(AVG(f.rating)::NUMERIC, 2) AS average_rating
FROM {{ ref('fact_rating') }} f
JOIN {{ ref('dim_user') }} u
    ON f.user_id = u.user_id
GROUP BY
    u.occupation
ORDER BY
    average_rating DESC

    -- SQL pre query tool
    -- SELECT occupation, average_rating
    --FROM dbt_reporting.rpt_avg_rating_by_occupation

    -- z grafu vidíme, že povolanie, má zanedbateľní vplyv na hodnotenie