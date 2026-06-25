WITH genome_score AS(
    SELECT * from {{ ref('src_genome_score') }}
)

SELECT 
    movie_id,
    tag_id,
    ROUND(relevance, 4) AS relevance_score
from genome_score
where relevance > 0