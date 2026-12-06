SELECT
    sc.country,
    COUNT(DISTINCT f.dim_customer_customer_id) AS customers,
    COUNT(DISTINCT f.order_id) AS order_count,
    ROUND(SUM(f.quantity * f.product_price), 2) AS revenue
FROM {{ ref('fact_order') }} f
JOIN {{ ref('dim_customer') }} c ON c.customer_id = f.dim_customer_customer_id
JOIN {{ ref('sdim_customer_country') }} sc ON sc.customer_id = c.country
GROUP BY sc.country
