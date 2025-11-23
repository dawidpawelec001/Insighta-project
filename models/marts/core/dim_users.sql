-- models/marts/core/dim_users.sql

SELECT
    id AS user_id,
    display_name,
    reputation,
    creation_date AS user_creation_date,
    location
FROM {{ source('stackoverflow_public', 'users') }}