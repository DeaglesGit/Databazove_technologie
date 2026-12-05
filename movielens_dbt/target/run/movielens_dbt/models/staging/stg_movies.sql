
  create view "movielens_dbt"."dbt_silver"."stg_movies__dbt_tmp"
    
    
  as (
    SELECT
    TRIM(id)::INT AS movie_id,
    TRIM(title) AS title,
    TRIM(release_year)::INT AS release_year
FROM "movielens_dbt"."bronze"."movies"
  );