SELECT
    time_id,
    CASE
        WHEN hour BETWEEN 5 AND 11 THEN 'morning'
        WHEN hour BETWEEN 12 AND 17 THEN 'afternoon'
        WHEN hour BETWEEN 18 AND 21 THEN 'evening'
        ELSE 'night'
    END AS part_of_day
FROM {{ ref('times_base') }}
