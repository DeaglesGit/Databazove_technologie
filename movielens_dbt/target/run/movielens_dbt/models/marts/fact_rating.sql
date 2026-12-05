
  
    

  create  table "movielens_dbt"."dbt_gold"."fact_rating__dbt_tmp"
  
  
    as
  
  (
    

SELECT
    r.rating_id,
    du.user_id,
    dm.movie_id,
    TO_CHAR(r.rated_at, 'YYYYMMDD')::INT AS date_id,
    TO_CHAR(r.rated_at, 'HH24MISS')::INT AS time_id,
    r.rating,
    COUNT(*) OVER (PARTITION BY r.movie_id)::INT AS rating_count,
    (r.rating / 5 * 100)::INT AS rating_percentage
FROM "movielens_dbt"."dbt_silver"."stg_ratings" r
JOIN "movielens_dbt"."dbt_gold"."dim_user" du ON du.user_id = r.user_id
JOIN "movielens_dbt"."dbt_gold"."dim_movie" dm ON dm.movie_id = r.movie_id
  );
  