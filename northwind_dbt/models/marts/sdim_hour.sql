SELECT
    time_id,
    hour,
    CASE WHEN hour % 12 = 0 THEN 12 ELSE hour % 12 END AS hour_12
FROM {{ ref('times_base') }}
