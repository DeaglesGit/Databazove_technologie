SELECT
    TRIM(education_id)::INT AS education_id,
    TRIM(name) AS name
FROM {{ source('bronze', 'education_levels') }}
