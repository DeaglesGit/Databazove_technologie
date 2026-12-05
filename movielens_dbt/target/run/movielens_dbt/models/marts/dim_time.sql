
  
    

  create  table "movielens_dbt"."dbt_gold"."dim_time__dbt_tmp"
  
  
    as
  
  (
    SELECT
    (sec / 3600) * 10000 + ((sec / 60) % 60) * 100 + sec % 60 AS time_id,
    MAKE_TIME(sec / 3600, (sec / 60) % 60, sec % 60) AS rated_time,
    sec % 60 AS second,
    (sec / 60) % 60 AS minute,
    sec / 3600 AS hour,
    CASE
        WHEN sec / 3600 BETWEEN 5 AND 11 THEN 'morning'
        WHEN sec / 3600 BETWEEN 12 AND 17 THEN 'afternoon'
        WHEN sec / 3600 BETWEEN 18 AND 21 THEN 'evening'
        ELSE 'night'
    END AS time_of_day
FROM GENERATE_SERIES(0, 86399) AS gs(sec)
  );
  