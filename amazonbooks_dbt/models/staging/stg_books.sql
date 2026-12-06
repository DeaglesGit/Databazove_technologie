WITH decoded AS (
    SELECT
        {{ clean_isbn('isbn') }} AS isbn,
        CASE WHEN title LIKE '#N_ZOV?' THEN NULL
             ELSE CONVERT_FROM(CONVERT_TO(title, 'LATIN1'), 'UTF8') END AS title,
        CONVERT_FROM(CONVERT_TO(author, 'LATIN1'), 'UTF8') AS author,
        TRIM(release_year) AS release_year,
        CONVERT_FROM(CONVERT_TO(publisher, 'LATIN1'), 'UTF8') AS publisher
    FROM {{ source('bronze', 'books') }}
    WHERE NULLIF(TRIM(isbn), '') IS NOT NULL
),

fixed AS (
    SELECT
        isbn,
        {{ fix_encoding('title') }} AS title,
        {{ fix_encoding('author') }} AS author,
        release_year,
        {{ fix_encoding('publisher') }} AS publisher
    FROM decoded
)

SELECT DISTINCT ON (isbn)
    isbn,
    {{ clean_text('title') }} AS title,
    {{ clean_text('author') }} AS author,
    CASE WHEN release_year ~ '^[0-9]{4}$' THEN
        CASE WHEN release_year::INT BETWEEN 1450 AND 2026 THEN release_year::INT END
    END AS release_year,
    {{ clean_text('publisher') }} AS publisher
FROM fixed
ORDER BY isbn, title