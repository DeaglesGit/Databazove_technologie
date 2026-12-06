SELECT
    date_id,
    EXTRACT(day FROM full_date)::INT AS day,
    TRIM(TO_CHAR(full_date, 'Day')) AS day_of_week
FROM {{ ref('dates_base') }}
