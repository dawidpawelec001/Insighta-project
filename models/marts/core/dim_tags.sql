-- models/marts/core/dim_tags.sql

SELECT
    ROW_NUMBER() OVER (ORDER BY tag_name) AS tag_id,
    tag_name
FROM (
    SELECT DISTINCT tag AS tag_name
    FROM {{ source('stackoverflow_public', 'posts_questions') }}, 
    UNNEST(SPLIT(tags, '|')) AS tag
)
WHERE tag_name IS NOT NULL