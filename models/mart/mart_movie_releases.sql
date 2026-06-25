{{ config(materialized='table') }}

WITH fact_ratings AS(
    SELECT * FROM {{ ref('fact_ratings') }}
),
seed_dates AS(
    SELECT * FROM {{ ref('seed_movie_release_dates') }}
)

SELECT
    f.*,
    CASE
        WHEN s.release_date is null then 'Unknown'
        ELSE 'Known'
    END AS release_info_available
FROM fact_ratings f
left join seed_dates s
on f.movie_id = s.movie_id