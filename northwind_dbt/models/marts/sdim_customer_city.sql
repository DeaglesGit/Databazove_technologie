SELECT
    customer_id,
    city
FROM {{ ref('stg_customers') }}
