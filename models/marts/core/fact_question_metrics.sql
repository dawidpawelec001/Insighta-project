-- models/marts/core/fact_question_metrics.sql

WITH questions AS (
    SELECT
        id AS question_id,
        owner_user_id AS question_owner_user_id,
        accepted_answer_id,
        creation_date AS question_creation_date,
        score,
        view_count,
        answer_count
    FROM {{ source('stackoverflow_public', 'posts_questions') }}
),

first_answer_time AS (
    SELECT
        parent_id AS question_id,
        MIN(creation_date) AS first_answer_time
    FROM {{ source('stackoverflow_public', 'posts_answers') }}
    GROUP BY 1
)

SELECT
    q.question_id,
    q.question_owner_user_id,
    q.question_creation_date,
    q.score,
    q.view_count,
    q.answer_count,
    -- Kluczowy miernik
    CASE WHEN q.accepted_answer_id IS NULL THEN 1 ELSE 0 END AS is_unanswered,
    TIMESTAMP_DIFF(fa.first_answer_time, q.question_creation_date, HOUR) AS first_answer_hours
FROM questions q
LEFT JOIN first_answer_time fa ON q.question_id = fa.question_id