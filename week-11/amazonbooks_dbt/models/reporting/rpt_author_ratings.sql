SELECT
    b.author,
    ROUND(AVG(f.rating), 2) AS average_rating,
    COUNT(*) AS total_ratings,
    COUNT(DISTINCT b.isbn) AS total_books
FROM {{ ref('fact_ratings') }} AS f
JOIN {{ ref('dim_book') }} AS b ON f.book_key = b.book_key
GROUP BY b.author
ORDER BY average_rating DESC
LIMIT 10