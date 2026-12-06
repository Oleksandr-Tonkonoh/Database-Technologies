SELECT
    CASE
        WHEN u.age < 18 THEN 'Under 18'
        WHEN u.age BETWEEN 18 AND 24 THEN '18-24'
        WHEN u.age BETWEEN 25 AND 34 THEN '25-34'
        WHEN u.age BETWEEN 35 AND 44 THEN '35-44'
        WHEN u.age BETWEEN 45 AND 54 THEN '45-54'
        WHEN u.age BETWEEN 55 AND 64 THEN '55-64'
        ELSE '65+'
    END AS age_group,
    ROUND(AVG(f.rating), 2) AS average_rating,
    COUNT(*) AS total_ratings
FROM {{ ref('fact_ratings') }} AS f
JOIN {{ ref('dim_user') }} AS u ON f.user_key = u.user_key
GROUP BY age_group
ORDER BY MIN(u.age)