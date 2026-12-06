SELECT employee_id,
        TRIM(last_name) AS last_name,
        TRIM(first_name) AS first_name,
        birth_date
FROM {{ source('bronze', 'employees') }}