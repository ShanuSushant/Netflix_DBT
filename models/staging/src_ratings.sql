{{ config(materialized = 'table')}}

WITH raw_ratings AS(
    SELECT * FROM NETFLIX.RAW.RAW_RATINGS
)
select
    userId as user_id,
    movieId as movie_id,
    rating,
    TO_TIMESTAMP_LTZ(timestamp) as rating_timestamp
from raw_ratings