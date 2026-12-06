SELECT orderdetail_id,
        order_id,
        product_id,
        quantity
FROM {{ source('bronze', 'orderdetails') }}