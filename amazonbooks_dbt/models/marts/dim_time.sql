SELECT
    (m / 60) * 100 + m % 60 AS time_id,
    MAKE_TIME(m / 60, m % 60, 0) AS rated_time,
    m / 60 AS hour,
    m % 60 AS minute,
    CASE
        WHEN m / 60 BETWEEN 5 AND 11 THEN 'morning'
        WHEN m / 60 BETWEEN 12 AND 17 THEN 'afternoon'
        WHEN m / 60 BETWEEN 18 AND 21 THEN 'evening'
        ELSE 'night'
    END AS time_of_day
FROM GENERATE_SERIES(0, 1439) AS gs(m)
