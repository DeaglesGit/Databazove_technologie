{{ config(materialized='ephemeral') }}

SELECT
    sec,
    (sec / 3600) * 10000 + ((sec / 60) % 60) * 100 + sec % 60 AS time_id,
    sec / 3600 AS hour
FROM GENERATE_SERIES(0, 86399) AS gs(sec)
