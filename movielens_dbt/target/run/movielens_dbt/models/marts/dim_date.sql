
  
    

  create  table "movielens_dbt"."dbt_gold"."dim_date__dbt_tmp"
  
  
    as
  
  (
    SELECT
    TO_CHAR(d, 'YYYYMMDD')::INT AS date_id,
    d::DATE AS rated_at,
    EXTRACT(day FROM d)::INT AS day,
    EXTRACT(month FROM d)::INT AS month,
    EXTRACT(year FROM d)::INT AS year,
    EXTRACT(isodow FROM d)::INT AS day_of_week,
    TRIM(TO_CHAR(d, 'Day')) AS day_name,
    EXTRACT(week FROM d)::INT AS week,
    TRIM(TO_CHAR(d, 'Month')) AS month_name,
    EXTRACT(quarter FROM d)::INT AS quarter
FROM GENERATE_SERIES(
    (SELECT MIN(rated_at)::DATE FROM "movielens_dbt"."dbt_silver"."stg_ratings"),
    (SELECT MAX(rated_at)::DATE FROM "movielens_dbt"."dbt_silver"."stg_ratings"),
    INTERVAL '1 day'
) AS gs(d)
  );
  