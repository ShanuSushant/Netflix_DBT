-- WITH raw_movies AS(
--     SELECT * FROM NETFLIX.RAW.raw_movies
-- )

-- When we have defined name for the source in source.yml file
WITH raw_movies AS(
    SELECT * FROM {{ source('NETFLIX', 'r_movies') }}
)

SELECT
    movieId as movie_id,
    title,
    genres
FROM raw_movies