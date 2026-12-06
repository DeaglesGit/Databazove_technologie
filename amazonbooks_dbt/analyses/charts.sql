SELECT rating::INT AS rating, rating_count, share_pct
FROM dbt_reporting.rpt_rating_distribution
ORDER BY rating;

SELECT day_name, rating_count, avg_rating
FROM dbt_reporting.rpt_ratings_by_weekday
ORDER BY day_of_week;

SELECT publisher, rating_count, rated_books, avg_rating
FROM dbt_reporting.rpt_top_publishers
ORDER BY rating_count DESC, publisher
LIMIT 10;

SELECT time_of_day, rating_count, avg_rating
FROM dbt_reporting.rpt_ratings_by_time_of_day
ORDER BY rating_count DESC;

SELECT education_level, rating_count, avg_rating
FROM dbt_reporting.rpt_ratings_by_education
ORDER BY avg_rating DESC;