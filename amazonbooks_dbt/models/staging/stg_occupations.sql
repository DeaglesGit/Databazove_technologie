SELECT
    TRIM(occupation_id)::INT AS occupation_id,
    TRIM(name) AS name
FROM {{ source('bronze', 'occupations') }}
