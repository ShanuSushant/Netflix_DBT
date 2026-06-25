WITH RAW_GENOME_TAGS AS(
    SELECT * FROM NETFLIX.RAW.RAW_GENOME_TAGS
)

select
    tagId as tag_id,
    tag
from RAW_GENOME_TAGS