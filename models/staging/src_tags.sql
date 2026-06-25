{{config(materialized='table')}}

WITH raw_tags AS(
    SELECT * FROM NETFLIX.RAW.RAW_TAGS
)

SELECT
    userID as user_id,
    movieId as movie_id,
    tag,
    TO_TIMESTAMP_LTZ(timestamp) as tag_timestamp
from raw_tags