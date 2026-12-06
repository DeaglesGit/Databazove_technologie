{{ config(
    indexes=[
        {'columns': ['dim_shipper_shipper_id']},
        {'columns': ['dim_employee_employee_id']},
        {'columns': ['dim_date_date_id']},
        {'columns': ['dim_product_product_id']},
        {'columns': ['dim_time_time_id']},
        {'columns': ['dim_customer_customer_id']},
        {'columns': ['dim_supplier_supplier_id']}
    ]
) }}

SELECT
    od.orderdetail_id,
    od.order_id,
    od.quantity,
    p.price AS product_price,
    sh.shipper_id AS dim_shipper_shipper_id,
    e.employee_id AS dim_employee_employee_id,
    dd.date_id AS dim_date_date_id,
    dp.product_id AS dim_product_product_id,
    dt.time_id AS dim_time_time_id,
    c.customer_id AS dim_customer_customer_id,
    s.supplier_id AS dim_supplier_supplier_id
FROM {{ ref('stg_orderdetails') }} od
JOIN {{ ref('stg_orders') }} o ON o.order_id = od.order_id
JOIN {{ ref('stg_products') }} p ON p.product_id = od.product_id
JOIN {{ ref('dim_product') }} dp ON dp.product_id = od.product_id
JOIN {{ ref('dim_date') }} dd ON dd.date_id = TO_CHAR(o.order_date, 'YYYYMMDD')::INT
JOIN {{ ref('dim_time') }} dt ON dt.time_id = TO_CHAR(o.order_date, 'HH24MISS')::INT
LEFT JOIN {{ ref('dim_customer') }} c ON c.customer_id = o.customer_id
LEFT JOIN {{ ref('dim_employee') }} e ON e.employee_id = o.employee_id
LEFT JOIN {{ ref('dim_shipper') }} sh ON sh.shipper_id = o.shipper_id
LEFT JOIN {{ ref('dim_supplier') }} s ON s.supplier_id = p.supplier_id
