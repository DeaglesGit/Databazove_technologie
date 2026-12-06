SELECT
    supplier_id,
    country
FROM {{ ref('stg_suppliers') }}
