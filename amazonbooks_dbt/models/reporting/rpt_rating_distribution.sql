SELECT
    f.rating,
    COUNT(*) AS rating_count,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 1) AS share_pct
FROM {{ ref('fact_rating') }} f
GROUP BY f.rating