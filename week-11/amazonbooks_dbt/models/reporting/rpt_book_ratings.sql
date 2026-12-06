SELECT
    b.title,
    b.author,
    ROUND(AVG(f.rating), 2) AS average_rating,
    COUNT(*) AS total_ratings
FROM {{ ref('fact_ratings') }} AS f
JOIN {{ ref('dim_book') }} AS b ON f.book_key = b.book_key
GROUP BY b.title, b.author
ORDER BY average_rating DESC
LIMIT 10