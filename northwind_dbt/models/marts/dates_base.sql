{{ config(materialized='ephemeral') }}

SELECT
    d::DATE AS full_date,
    TO_CHAR(d, 'YYYYMMDD')::INT AS date_id
FROM GENERATE_SERIES(
    (SELECT MIN(order_date)::DATE FROM {{ ref('stg_orders') }}),
    (SELECT MAX(order_date)::DATE FROM {{ ref('stg_orders') }}),
    INTERVAL '1 day'
) AS gs(d)
