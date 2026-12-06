SELECT
    e.employee_id,
    e.first_name || ' ' || e.last_name AS employee_name,
    COUNT(DISTINCT f.order_id) AS order_count,
    ROUND(SUM(f.quantity * f.product_price), 2) AS revenue
FROM {{ ref('fact_order') }} f
JOIN {{ ref('dim_employee') }} e ON e.employee_id = f.dim_employee_employee_id
GROUP BY e.employee_id, e.first_name, e.last_name
