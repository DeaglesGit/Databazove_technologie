SELECT
    t.time_of_day,
    COUNT(*) AS rating_count,
    ROUND(AVG(f.rating), 2) AS avg_rating
FROM {{ ref('fact_rating') }} f
JOIN {{ ref('dim_time') }} t ON t.time_id = f.time_id
GROUP BY t.time_of_day