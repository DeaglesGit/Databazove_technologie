SELECT
    b.publisher,
    COUNT(*) AS rating_count,
    COUNT(DISTINCT b.book_key) AS rated_books,
    ROUND(AVG(f.rating), 2) AS avg_rating
FROM {{ ref('fact_rating') }} f
JOIN {{ ref('dim_book') }} b ON b.book_key = f.book_key
WHERE b.publisher <> 'Unknown'
GROUP BY b.publisher