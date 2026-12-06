SELECT
    ISBN::VARCHAR(30) AS ISBN,
    title::VARCHAR(255) AS title,
    author::VARCHAR(255) AS author,
    release_year::VARCHAR(10) AS release_year,
    publisher::VARCHAR(255) AS publisher
FROM {{ ref('stg_books') }}