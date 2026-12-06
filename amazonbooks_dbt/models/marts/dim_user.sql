WITH versions AS (
    SELECT
        user_id,
        age,
        occupation_id,
        education_id,
        dbt_valid_from,
        dbt_valid_to,
        ROW_NUMBER() OVER (PARTITION BY user_id ORDER BY dbt_valid_from) AS version_number
    FROM {{ ref('snap_users') }}
)
SELECT
    ROW_NUMBER() OVER (ORDER BY v.user_id, v.version_number)::INT AS user_key,
    v.user_id,
    u.first_name,
    u.last_name,
    u.gender,
    v.age,
    CASE
        WHEN v.age IS NULL THEN 'Unknown'
        WHEN v.age < 25 THEN '18-24'
        WHEN v.age < 35 THEN '25-34'
        WHEN v.age < 45 THEN '35-44'
        WHEN v.age < 55 THEN '45-54'
        WHEN v.age < 65 THEN '55-64'
        ELSE '65+'
    END AS age_group,
    COALESCE(o.name, 'Unknown') AS occupation,
    COALESCE(e.name, 'Unknown') AS education_level,
    CASE WHEN v.version_number = 1 THEN TIMESTAMP '1900-01-01' ELSE v.dbt_valid_from END AS valid_from,
    COALESCE(v.dbt_valid_to, TIMESTAMP '9999-12-31') AS valid_to,
    v.dbt_valid_to IS NULL AS is_current
FROM versions v
LEFT JOIN {{ ref('stg_users') }} u ON u.user_id = v.user_id
LEFT JOIN {{ ref('stg_occupations') }} o ON o.occupation_id = v.occupation_id
LEFT JOIN {{ ref('stg_education_levels') }} e ON e.education_id = v.education_id
