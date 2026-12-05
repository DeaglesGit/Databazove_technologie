
  create view "movielens_dbt"."dbt_reporting"."rpt_movie_ratings__dbt_tmp"
    
    
  as (
    SELECT
    m.movie_id,
    m.title,
    m.release_year,
    m.genre_name,
    COUNT(*) AS rating_count,
    ROUND(AVG(r.rating), 2) AS avg_rating
FROM "movielens_dbt"."dbt_gold"."fact_rating" r
JOIN "movielens_dbt"."dbt_gold"."dim_movie" m ON m.movie_id = r.movie_id
GROUP BY m.movie_id, m.title, m.release_year, m.genre_name
  );