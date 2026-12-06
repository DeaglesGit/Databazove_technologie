SELECT
    product_id,
    product_name,
    category_id AS category
FROM {{ ref('stg_products') }}
