SELECT
    q AS quarter_id,
    'Q' || q::TEXT AS quarter,
    'Quarter ' || q::TEXT AS quarter_label
FROM GENERATE_SERIES(1, 4) AS q