SELECT
    b.ISBN,
    b.title,
    COUNT(f.rating_id) AS number_of_ratings,
    ROUND(AVG(f.rating)::NUMERIC, 2) AS average_rating
FROM {{ ref('fact_rating') }} f
JOIN {{ ref('dim_book') }} b
    ON f.ISBN = b.ISBN
GROUP BY
    b.ISBN,
    b.title
HAVING COUNT(f.rating_id) >= 2
ORDER BY
    average_rating DESC,
    number_of_ratings DESC
LIMIT 20

-- SQL pre Query Tool
-- SELECT title, average_rating
-- FROM dbt_reporting.rpt_best_rated_books

-- vypliva mi to, že knihy nemajú vela hodnotení, s tým že pri COUNT rating_id >= 10 to nevratilo nic a rovnako aj pri 5