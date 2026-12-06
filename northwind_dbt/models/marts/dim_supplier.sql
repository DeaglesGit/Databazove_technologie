SELECT
    supplier_id,
    supplier_name,
    supplier_id AS city_supplier_id,
    supplier_id AS address_supplier_id,
    supplier_id AS country_supplier_id
FROM {{ ref('stg_suppliers') }}
