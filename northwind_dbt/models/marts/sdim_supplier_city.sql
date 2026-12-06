SELECT
    supplier_id,
    city,
    postal_code
FROM {{ ref('stg_suppliers') }}
