SELECT
    date_id,
    EXTRACT(quarter FROM full_date)::INT::TEXT AS quarter,
    'Q' || EXTRACT(quarter FROM full_date)::INT AS quarter_label
FROM {{ ref('dates_base') }}
