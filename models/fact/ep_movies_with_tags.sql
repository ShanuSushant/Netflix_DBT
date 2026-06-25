WITH fct_movies_with_tags AS (
    select * from {{ ref('dim_movies_with_tags') }}
)

select * from fct_movies_with_tags