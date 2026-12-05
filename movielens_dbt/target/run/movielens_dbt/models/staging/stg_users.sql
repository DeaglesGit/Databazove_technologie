
  create view "movielens_dbt"."dbt_silver"."stg_users__dbt_tmp"
    
    
  as (
    -- Active: 1790414987768@@127.0.0.1@5432@movielens_dbt
SELECT
    TRIM(id)::INT AS user_id,
    TRIM(age)::INT AS age,
    UPPER(TRIM(gender)) AS gender,
    TRIM(occupation_id)::INT AS occupation_id,
    TRIM(zip_code) AS zip_code
FROM "movielens_dbt"."bronze"."users"
  );