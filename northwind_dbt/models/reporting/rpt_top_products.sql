SELECT
    p.product_id,
    p.product_name,
    c.category_name,
    SUM(f.quantity) AS items_sold,
    ROUND(SUM(f.quantity * f.product_price), 2) AS revenue
FROM {{ ref('fact_order') }} f
JOIN {{ ref('dim_product') }} p ON p.product_id = f.dim_product_product_id
JOIN {{ ref('sdim_category') }} c ON c.category_id = p.category
GROUP BY p.product_id, p.product_name, c.category_name
