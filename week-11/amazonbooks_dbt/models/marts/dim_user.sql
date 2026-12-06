WITH users AS (
    SELECT
        u.user_id,
        u.first_name,
        u.last_name,
        u.age,
        u.gender,
        o.occupation_name,
        e.education_name
    FROM {{ ref('stg_users') }} AS u
    LEFT JOIN {{ ref('stg_occupations') }} AS o ON u.occupation_id = o.occupation_id
    LEFT JOIN {{ ref('stg_education_levels') }} AS e ON u.education_id = e.education_id
)

SELECT
    ROW_NUMBER() OVER (ORDER BY user_id) AS user_key,
    user_id,
    first_name,
    last_name,
    age,
    gender,
    occupation_name AS occupation,
    education_name AS education
FROM users