SELECT
    d.year,
    d.month,
    COUNT(f.rating_id) AS number_of_ratings,
    ROUND(AVG(f.rating)::NUMERIC, 2) AS average_rating,
    MIN(f.rating) AS minimum_rating,
    MAX(f.rating) AS maximum_rating
FROM {{ ref('fact_rating') }} f
JOIN {{ ref('dim_date') }} d
    ON f.date_id = d.date_id
GROUP BY
    d.year,
    d.month
ORDER BY
    d.year,
    d.month

    -- SQL pre query tool
    --SELECT month, number_of_ratings
    --FROM dbt_reporting.rpt_rating_by_time

    -- z grafu vidíme, že počet hodnotení je relatívne stabilný a pohybuje sa okolo 300/mesiac
    -- taktiež vidíme, že luďia častejšie hodnotia počas augusta