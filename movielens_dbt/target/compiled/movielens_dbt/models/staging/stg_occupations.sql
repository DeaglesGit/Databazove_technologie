SELECT
    TRIM(id)::INT AS occupation_id,
    TRIM(name) AS occupation_name
FROM "movielens_dbt"."bronze"."occupations"