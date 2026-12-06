SELECT
    time_id,
    (sec / 60) % 60 AS minute,
    sec % 60 AS second,
    CASE WHEN hour < 12 THEN 'AM' ELSE 'PM' END AS am_pm,
    time_id AS part_of_day,
    time_id AS hour
FROM {{ ref('times_base') }}
