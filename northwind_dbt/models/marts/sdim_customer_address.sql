SELECT
    customer_id,
    address
FROM {{ ref('stg_customers') }}
