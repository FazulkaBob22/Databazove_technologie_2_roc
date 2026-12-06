SELECT
    m.title,
    ROUND(AVG(r.rating), 2) AS avg_rating,
    COUNT(*) AS rating_count
    
FROM {{ ref('fact_rating') }} r
JOIN {{ ref('dim_movie') }} m ON m.movie_id = r.movie_id
GROUP BY m.title, r.rating
HAVING COUNT(*) >= 100
ORDER BY avg_rating DESC
LIMIT 10