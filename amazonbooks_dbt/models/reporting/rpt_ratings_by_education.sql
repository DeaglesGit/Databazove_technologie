SELECT
    u.education_level,
    COUNT(*) AS rating_count,
    ROUND(AVG(f.rating), 2) AS avg_rating
FROM {{ ref('fact_rating') }} f
JOIN {{ ref('dim_user') }} u ON u.user_key = f.user_key
GROUP BY u.education_level
