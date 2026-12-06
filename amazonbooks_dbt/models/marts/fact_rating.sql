{{ config(
    indexes=[
        {'columns': ['user_key']},
        {'columns': ['book_key']},
        {'columns': ['date_id']},
        {'columns': ['time_id']}
    ]
) }}

SELECT
    r.rating_id,
    u.user_key,
    b.book_key,
    TO_CHAR(r.rated_at, 'YYYYMMDD')::INT AS date_id,
    TO_CHAR(r.rated_at, 'HH24MI')::INT AS time_id,
    r.rating,
    ROW_NUMBER() OVER (PARTITION BY r.user_id ORDER BY r.rated_at, r.rating_id)::INT AS user_rating_order
FROM {{ ref('stg_ratings') }} r
JOIN {{ ref('dim_user') }} u
    ON u.user_id = r.user_id
    AND r.rated_at >= u.valid_from
    AND r.rated_at < u.valid_to
JOIN {{ ref('dim_book') }} b ON b.isbn = r.isbn