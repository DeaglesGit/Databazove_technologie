SELECT product_id,
        TRIM(product_name) AS product_name,
        supplier_id,
        category_id,
        NULLIF(TRIM(unit), '') AS unit,
        price
FROM {{ source('bronze', 'products') }}