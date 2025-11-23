-- models/marts/core/bridge_question_tag.sql

SELECT
    q.id AS question_id,
    t.tag_id
FROM {{ source('stackoverflow_public', 'posts_questions') }} q
CROSS JOIN UNNEST(SPLIT(q.tags, '|')) AS tag_name
INNER JOIN {{ ref('dim_tags') }} t
    ON tag_name = t.tag_name
WHERE q.tags IS NOT NULL