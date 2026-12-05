
  create view "movielens_dbt"."dbt_reporting"."rpt_ratings_by_age_groups__dbt_tmp"
    
    
  as (
    SELECT
    u.age_group,
    COUNT(*) AS rating_count,
    ROUND(AVG(r.rating), 2) AS avg_rating,
    COUNT(DISTINCT r.user_id) AS active_users
FROM "movielens_dbt"."dbt_gold"."fact_rating" r
JOIN "movielens_dbt"."dbt_gold"."dim_user" u ON u.user_id = r.user_id
GROUP BY u.age_group
  );