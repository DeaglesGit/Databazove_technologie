
  create view "movielens_dbt"."dbt_silver"."stg_genres__dbt_tmp"
    
    
  as (
    SELECT
    TRIM(id)::INT AS genre_id,
    TRIM(name) AS genre_name
FROM "movielens_dbt"."bronze"."genres"
  );