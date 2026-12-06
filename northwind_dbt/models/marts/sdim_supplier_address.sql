SELECT
    supplier_id,
    address
FROM {{ ref('stg_suppliers') }}
