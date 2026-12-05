
  create view "movielens_dbt"."dbt_silver"."stg_genres_movies__dbt_tmp"
    
    
  as (
    SELECT
    TRIM(id)::INT AS genre_movie_id,
    TRIM(movie_id)::INT AS movie_id,
    TRIM(genre_id)::INT AS genre_id
FROM "movielens_dbt"."bronze"."genres_movies"
  );