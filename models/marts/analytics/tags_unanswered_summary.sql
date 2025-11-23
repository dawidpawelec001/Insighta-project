-- models/marts/analytics/tags_unanswered_summary.sql

{{ config(
    materialized='view'
) }}

SELECT
    t.tag_name,
    COUNT(m.question_id) AS total_questions,
    SUM(m.is_unanswered) AS unanswered_count,
    ROUND(100 * SUM(m.is_unanswered) / COUNT(m.question_id), 2) AS pct_unanswered,
    ROUND(AVG(m.first_answer_hours), 2) AS avg_first_answer_hours
FROM {{ ref('fact_question_metrics') }} m
INNER JOIN {{ ref('bridge_question_tag') }} b ON m.question_id = b.question_id
INNER JOIN {{ ref('dim_tags') }} t ON b.tag_id = t.tag_id
GROUP BY 1
ORDER BY unanswered_count DESC