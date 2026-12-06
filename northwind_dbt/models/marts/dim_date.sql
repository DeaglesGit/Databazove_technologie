SELECT
    date_id,
    EXTRACT(week FROM full_date)::INT AS week,
    EXTRACT(year FROM full_date)::INT AS year,
    date_id AS month,
    date_id AS day,
    date_id AS quarter
FROM {{ ref('dates_base') }}
