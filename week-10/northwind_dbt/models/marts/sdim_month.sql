SELECT
    m AS month_id,
    m AS month,
    TO_CHAR(TO_DATE(m::TEXT, 'MM'), 'FMMonth') AS month_name
FROM GENERATE_SERIES(1, 12) AS m