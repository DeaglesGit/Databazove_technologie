
  create view "movielens_dbt"."dbt_silver"."stg_age_groups__dbt_tmp"
    
    
  as (
    SELECT
    TRIM(id)::INT AS age_group_id,
    TRIM(name) AS age_group_name
FROM "movielens_dbt"."bronze"."age_group"
  );