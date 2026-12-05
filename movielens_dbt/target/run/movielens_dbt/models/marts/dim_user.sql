
  
    

  create  table "movielens_dbt"."dbt_gold"."dim_user__dbt_tmp"
  
  
    as
  
  (
    SELECT
    u.user_id,
    u.gender,
    u.zip_code,
    COALESCE(a.age_group_name, 'unknown') AS age_group,
    COALESCE(o.occupation_name, 'unknown') AS occupation
FROM "movielens_dbt"."dbt_silver"."stg_users" u
LEFT JOIN "movielens_dbt"."dbt_silver"."stg_age_groups" a ON a.age_group_id = u.age
LEFT JOIN "movielens_dbt"."dbt_silver"."stg_occupations" o ON o.occupation_id = u.occupation_id
  );
  