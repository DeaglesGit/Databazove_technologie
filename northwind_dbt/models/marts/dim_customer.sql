SELECT
    customer_id,
    customer_name,
    customer_id AS address,
    customer_id AS country,
    customer_id AS city
FROM {{ ref('stg_customers') }}
