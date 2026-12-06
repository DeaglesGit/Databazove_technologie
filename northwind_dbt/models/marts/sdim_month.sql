SELECT
    date_id,
    EXTRACT(month FROM full_date)::INT AS month,
    TRIM(TO_CHAR(full_date, 'Month')) AS month_name
FROM {{ ref('dates_base') }}
