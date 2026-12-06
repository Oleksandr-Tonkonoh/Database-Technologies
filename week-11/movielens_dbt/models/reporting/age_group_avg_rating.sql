SELECT
    u.age_group,
    ROUND(AVG(r.rating), 2) AS avg_rating
FROM {{ ref('fact_rating') }} r
JOIN {{ ref('dim_user') }} u ON r.user_id = u.user_id
GROUP BY u.age_group
ORDER BY u.age_group