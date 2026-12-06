WITH ratings AS (
    SELECT
        TRIM(user_id)::INT AS user_id,
        {{ clean_isbn('isbn') }} AS isbn,
        TRIM(rating)::NUMERIC(3,1) AS rating,
        TRIM(rated_at)::TIMESTAMP AS rated_at
    FROM {{ source('bronze', 'ratings') }}
)
SELECT
    ROW_NUMBER() OVER (ORDER BY rated_at, user_id, isbn)::INT AS rating_id,
    user_id,
    isbn,
    rating,
    rated_at
FROM ratings
