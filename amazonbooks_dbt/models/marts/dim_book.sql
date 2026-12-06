SELECT
    ROW_NUMBER() OVER (ORDER BY isbn)::INT AS book_key,
    isbn,
    COALESCE(title, 'Unknown') AS title,
    COALESCE(author, 'Unknown') AS author,
    release_year,
    release_year / 10 * 10 AS release_decade,
    COALESCE(publisher, 'Unknown') AS publisher
FROM {{ ref('stg_books') }}
