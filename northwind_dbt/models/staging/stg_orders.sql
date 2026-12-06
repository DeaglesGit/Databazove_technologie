SELECT order_id,
        customer_id,
        employee_id,
        order_date,
        shipper_id
FROM {{ source('bronze', 'orders') }}