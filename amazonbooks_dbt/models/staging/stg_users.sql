SELECT
    TRIM(user_id)::INT AS user_id,
    NULLIF(TRIM(first_name), '') AS first_name,
    NULLIF(TRIM(last_name), '') AS last_name,
    NULLIF(TRIM(age), '')::INT AS age,
    NULLIF(TRIM(gender), '') AS gender,
    NULLIF(TRIM(occupation_id), '')::INT AS occupation_id,
    NULLIF(TRIM(education_id), '')::INT AS education_id
FROM {{ source('bronze', 'users') }}
