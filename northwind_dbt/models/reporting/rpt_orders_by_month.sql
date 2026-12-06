SELECT
    MAKE_DATE(d.year, m.month, 1) AS order_month,
    COUNT(DISTINCT f.order_id) AS order_count,
    SUM(f.quantity) AS items_sold,
    ROUND(SUM(f.quantity * f.product_price), 2) AS revenue
FROM {{ ref('fact_order') }} f
JOIN {{ ref('dim_date') }} d ON d.date_id = f.dim_date_date_id
JOIN {{ ref('sdim_month') }} m ON m.date_id = d.month
GROUP BY MAKE_DATE(d.year, m.month, 1)
